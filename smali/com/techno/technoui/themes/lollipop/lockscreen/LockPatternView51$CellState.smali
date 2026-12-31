.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
.super Ljava/lang/Object;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "CellState"
.end annotation

.field public alpha:F

.field public lineAnimator:Landroid/animation/ValueAnimator;

.field public lineEndX:F

.field public lineEndY:F

.field public scale:F

.field public size:F

.field public translateY:F

.method public constructor <init>()V
  .registers 4
  .prologue
    const/high16 v2, 0x3f800000
    const/4 v1, 1
  .line 184
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 185
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->scale:F
  .line 186
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->translateY:F
  .line 187
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->alpha:F
  .line 189
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndX:F
  .line 190
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndY:F
    return-void
.end method
