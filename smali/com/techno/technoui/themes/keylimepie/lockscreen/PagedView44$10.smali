.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onFlingToDelete(Landroid/graphics/PointF;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCount:I

.field private mOffset:F

.field private mStartTime:J

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.field final synthetic val$startTime:J

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;J)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 2407
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iput-wide p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->val$startTime:J
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 2408
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
  .line 2412
    iget-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->val$startTime:J
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mStartTime:J
  .line 2413
    return-void
.end method

.method public getInterpolation(F)F
  .registers 8
  .prologue
  .line 2417
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
    if-gez v0, :L1
  .line 2418
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
  :L0
  .line 2424
    const/high16 v0, 0x3f800000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mOffset:F
    add-float/2addr v1, p1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
  :L1
  .line 2419
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
    if-nez v0, :L0
  .line 2420
    const/high16 v0, 0x3f000000
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mStartTime:J
    sub-long/2addr v2, v4
    long-to-float v1, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
  .line 2421
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$900(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
  .line 2420
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mOffset:F
  .line 2422
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$10;->mCount:I
    goto :L0
.end method
