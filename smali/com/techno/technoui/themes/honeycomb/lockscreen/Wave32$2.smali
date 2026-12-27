.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Wave32.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)V
  .registers 2
  .prologue
  .line 425
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 10
  .prologue
  .line 427
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$200(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v1
    sub-float/2addr v0, v1
    float-to-double v0, v0
  .line 428
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$300(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$400(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v3
    sub-float/2addr v2, v3
    float-to-double v2, v2
  .line 429
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
  .line 430
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v1
    const/4 v2, 3
    if-ne v1, v2, :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$500(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v1
    if-ge v0, v1, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
  .line 431
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$600(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)J
    move-result-wide v0
    const-wide/16 v2, 100
    cmp-long v0, v0, v2
    if-ltz v0, :L2
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    const-wide/16 v2, 2000
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$600(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)J
    move-result-wide v4
    const-wide/16 v6, 15
    add-long/2addr v4, v6
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$602(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;J)J
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$800(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)Ljava/util/ArrayList;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$700(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;
  .line 435
    const/4 v0, 0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setAlpha(F)V
  .line 436
    const v0, 1045220557
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleX(F)V
  .line 437
    const v0, 1045220557
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setScaleY(F)V
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$100(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setX(F)V
  .line 439
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$300(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->setY(F)V
  .line 441
    const-wide/16 v2, 2000
    const-wide/16 v4, 0
    const-string v6, "x"
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$200(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v7
    const/4 v8, 1
    invoke-virtual/range { v1 .. v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 442
    const-wide/16 v2, 2000
    const-wide/16 v4, 0
    const-string v6, "y"
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$400(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)F
    move-result v7
    const/4 v8, 1
    invoke-virtual/range { v1 .. v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 443
    const-wide/16 v2, 1333
    const-wide/16 v4, 0
    const-string v6, "alpha"
    const/high16 v7, 0x3f800000
    const/4 v8, 1
    invoke-virtual/range { v1 .. v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 444
    const-wide/16 v2, 2000
    const-wide/16 v4, 0
    const-string v6, "scaleX"
    const/high16 v7, 0x3f800000
    const/4 v8, 1
    invoke-virtual/range { v1 .. v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 445
    const-wide/16 v2, 2000
    const-wide/16 v4, 0
    const-string v6, "scaleY"
    const/high16 v7, 0x3f800000
    const/4 v8, 1
    invoke-virtual/range { v1 .. v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 447
    const-wide/16 v2, 1000
    const-wide/16 v4, 1300
    const-string v6, "alpha"
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual/range { v1 .. v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->addAnimTo(JJLjava/lang/String;FZ)Landroid/animation/ObjectAnimator;
  .line 448
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/DrawableHolder;->startAnimations(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 450
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$700(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v1
    add-int/lit8 v1, v1, 1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$900(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v2
    rem-int/2addr v1, v2
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$702(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;I)I
  :L0
  .line 455
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$1000(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)Z
    move-result v0
    if-eqz v0, :L3
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$1102(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;Z)Z
  :L1
  .line 461
    return-void
  :L2
  .line 453
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    const-wide/16 v2, 12
    invoke-static { v0, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$614(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;J)J
    goto :L0
  :L3
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$1200(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)Ljava/lang/Runnable;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$2;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$600(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)J
    move-result-wide v2
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
.end method
