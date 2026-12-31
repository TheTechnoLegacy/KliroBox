.class public abstract Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;
.super Ljava/lang/Object;
.source "StackIndentationFunctor.java"

.field protected mDistanceToPeekStart:I

.field protected mMaxItemsInStack:I

.field protected mPeekSize:I

.field protected mStackStartsAtPeek:Z

.field protected mTotalTransitionDistance:I

.method constructor <init>(III)V
  .registers 5
  .prologue
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mDistanceToPeekStart:I
  .line 55
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mDistanceToPeekStart:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mStackStartsAtPeek:Z
  .line 56
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mMaxItemsInStack:I
  .line 57
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mPeekSize:I
  .line 58
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->updateTotalTransitionDistance()V
  .line 60
    return-void
  :L1
  .line 55
    const/4 v0, 0
    goto :L0
.end method

.method private updateTotalTransitionDistance()V
  .registers 3
  .prologue
  .line 63
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mDistanceToPeekStart:I
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mPeekSize:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mTotalTransitionDistance:I
  .line 64
    return-void
.end method

.method public abstract getValue(F)F
.end method

.method public setDistanceToPeekStart(I)V
  .registers 3
  .prologue
  .line 72
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mDistanceToPeekStart:I
  .line 73
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mDistanceToPeekStart:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mStackStartsAtPeek:Z
  .line 74
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->updateTotalTransitionDistance()V
  .line 75
    return-void
  :L1
  .line 73
    const/4 v0, 0
    goto :L0
.end method

.method public setPeekSize(I)V
  .registers 2
  .prologue
  .line 67
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->mPeekSize:I
  .line 68
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackIndentationFunctor;->updateTotalTransitionDistance()V
  .line 69
    return-void
.end method
