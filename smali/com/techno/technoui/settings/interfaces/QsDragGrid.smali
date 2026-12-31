.class public Lcom/techno/technoui/settings/interfaces/QsDragGrid;
.super Landroid/view/ViewGroup;
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.source "QsDragGrid.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;
  }
.end annotation

.field public static animT:I

.field protected cellGap:I

.field protected childHeight:I

.field protected childWidth:I

.field protected colCount:I

.field protected dragged:I

.field protected enabled:Z

.field protected handler:Landroid/os/Handler;

.field protected isDelete:Z

.field protected lastDelta:F

.field protected lastTarget:I

.field protected lastX:I

.field protected lastY:I

.field protected newPositions:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field protected onRearrangeListener:Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;

.field protected scroll:I

.field protected secondaryOnClickListener:Landroid/view/View$OnClickListener;

.field protected touching:Z

.field protected updateTask:Ljava/lang/Runnable;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 37
    const/16 v0, 150
    sput v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->animT:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 5
  .prologue
    const/4 v2, 0
    const/4 v1, -1
  .line 48
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 32
    iput v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 33
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
  .line 34
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->handler:Landroid/os/Handler;
  .line 35
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastX:I
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
  .line 36
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->enabled:Z
    iput-boolean v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
    iput-boolean v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
  .line 38
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
  .line 88
    new-instance v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;-><init>(Lcom/techno/technoui/settings/interfaces/QsDragGrid;)V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->updateTask:Ljava/lang/Runnable;
  .line 49
    invoke-direct { p0, p1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->init(Landroid/content/Context;)V
  .line 50
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .prologue
    const/4 v2, 0
    const/4 v1, -1
  .line 53
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 32
    iput v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 33
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
  .line 34
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->handler:Landroid/os/Handler;
  .line 35
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastX:I
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
    iput v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
  .line 36
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->enabled:Z
    iput-boolean v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
    iput-boolean v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
  .line 38
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
  .line 88
    new-instance v0, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid$1;-><init>(Lcom/techno/technoui/settings/interfaces/QsDragGrid;)V
    iput-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->updateTask:Ljava/lang/Runnable;
  .line 54
    invoke-direct { p0, p1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->init(Landroid/content/Context;)V
  .line 55
    return-void
.end method

.method private init(Landroid/content/Context;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setListeners()V
  .line 65
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setChildrenDrawingOrderEnabled(Z)V
  .line 66
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setClipChildren(Z)V
  .line 67
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setClipToPadding(Z)V
  .line 68
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
  .line 69
    return-void
.end method

.method public addView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 118
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    const/4 v1, -1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 120
    return-void
.end method

.method public addView(Landroid/view/View;I)V
  .registers 5
  .prologue
  .line 112
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    const/4 v1, -1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 114
    return-void
.end method

.method protected animateDragged()V
  .registers 11
  .prologue
    const v1, 1059766403
    const/4 v9, 1
    const/high16 v2, 0x3f800000
  .line 357
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 358
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getCoorFromIndex(I)Landroid/graphics/Point;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Point;->x:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    div-int/lit8 v3, v3, 2
    add-int/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getCoorFromIndex(I)Landroid/graphics/Point;
    move-result-object v3
    iget v3, v3, Landroid/graphics/Point;->y:I
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    div-int/lit8 v4, v4, 2
    add-int/2addr v3, v4
  .line 360
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    mul-int/lit8 v4, v4, 3
    div-int/lit8 v4, v4, 4
    sub-int/2addr v0, v4
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    mul-int/lit8 v4, v4, 3
    div-int/lit8 v4, v4, 4
    sub-int/2addr v3, v4
  .line 361
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    mul-int/lit8 v4, v4, 3
    div-int/lit8 v4, v4, 2
    add-int/2addr v4, v0
    iget v5, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    mul-int/lit8 v5, v5, 3
    div-int/lit8 v5, v5, 2
    add-int/2addr v5, v3
    invoke-virtual { v7, v0, v3, v4, v5 }, Landroid/view/View;->layout(IIII)V
  .line 362
    new-instance v8, Landroid/view/animation/AnimationSet;
    invoke-direct { v8, v9 }, Landroid/view/animation/AnimationSet;-><init>(Z)V
  .line 363
    new-instance v0, Landroid/view/animation/ScaleAnimation;
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    mul-int/lit8 v3, v3, 3
    div-int/lit8 v3, v3, 4
    int-to-float v5, v3
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    mul-int/lit8 v3, v3, 3
    div-int/lit8 v3, v3, 4
    int-to-float v6, v3
    move v3, v1
    move v4, v2
    invoke-direct/range { v0 .. v6 }, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V
  .line 365
    sget v1, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->animT:I
    int-to-long v4, v1
    invoke-virtual { v0, v4, v5 }, Landroid/view/animation/ScaleAnimation;->setDuration(J)V
  .line 366
    new-instance v1, Landroid/view/animation/AlphaAnimation;
    const/high16 v3, 0x3f000000
    invoke-direct { v1, v2, v3 }, Landroid/view/animation/AlphaAnimation;-><init>(FF)V
  .line 367
    sget v2, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->animT:I
    int-to-long v2, v2
    invoke-virtual { v1, v2, v3 }, Landroid/view/animation/AlphaAnimation;->setDuration(J)V
  .line 369
    invoke-virtual { v8, v0 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 370
    invoke-virtual { v8, v1 }, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V
  .line 371
    invoke-virtual { v8, v9 }, Landroid/view/animation/AnimationSet;->setFillEnabled(Z)V
  .line 372
    invoke-virtual { v8, v9 }, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V
  .line 374
    invoke-virtual { v7 }, Landroid/view/View;->clearAnimation()V
  .line 375
    invoke-virtual { v7, v8 }, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
  .line 376
    return-void
.end method

.method protected animateGap(I)V
  .registers 15
  .prologue
    const/4 v12, 1
    const/4 v1, 0
  .line 379
    move v9, v1
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v0
    if-ge v9, v0, :L6
  .line 380
    invoke-virtual { p0, v9 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v11
  .line 381
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-ne v9, v0, :L2
  :L1
  .line 379
    add-int/lit8 v0, v9, 1
    move v9, v0
    goto :L0
  :L2
  .line 384
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-ge v0, p1, :L5
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    add-int/lit8 v0, v0, 1
    if-lt v9, v0, :L5
    if-gt v9, p1, :L5
  .line 385
    add-int/lit8 v0, v9, -1
    move v10, v0
  :L3
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    invoke-virtual { v0, v9 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v2, -1
    if-eq v0, v2, :L7
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    invoke-virtual { v0, v9 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L4
  .line 393
    if-eq v0, v10, :L1
  .line 396
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getCoorFromIndex(I)Landroid/graphics/Point;
    move-result-object v0
  .line 397
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getCoorFromIndex(I)Landroid/graphics/Point;
    move-result-object v2
  .line 398
    new-instance v3, Landroid/graphics/Point;
    iget v4, v0, Landroid/graphics/Point;->x:I
    invoke-virtual { v11 }, Landroid/view/View;->getLeft()I
    move-result v5
    sub-int/2addr v4, v5
    iget v0, v0, Landroid/graphics/Point;->y:I
  .line 399
    invoke-virtual { v11 }, Landroid/view/View;->getTop()I
    move-result v5
    sub-int/2addr v0, v5
    invoke-direct { v3, v4, v0 }, Landroid/graphics/Point;-><init>(II)V
  .line 400
    new-instance v5, Landroid/graphics/Point;
    iget v0, v2, Landroid/graphics/Point;->x:I
    invoke-virtual { v11 }, Landroid/view/View;->getLeft()I
    move-result v4
    sub-int/2addr v0, v4
    iget v2, v2, Landroid/graphics/Point;->y:I
  .line 401
    invoke-virtual { v11 }, Landroid/view/View;->getTop()I
    move-result v4
    sub-int/2addr v2, v4
    invoke-direct { v5, v0, v2 }, Landroid/graphics/Point;-><init>(II)V
  .line 403
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    iget v2, v3, Landroid/graphics/Point;->x:I
    int-to-float v2, v2
    iget v4, v5, Landroid/graphics/Point;->x:I
    int-to-float v4, v4
    iget v3, v3, Landroid/graphics/Point;->y:I
    int-to-float v6, v3
    iget v3, v5, Landroid/graphics/Point;->y:I
    int-to-float v8, v3
    move v3, v1
    move v5, v1
    move v7, v1
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
  .line 407
    sget v2, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->animT:I
    int-to-long v2, v2
    invoke-virtual { v0, v2, v3 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
  .line 408
    invoke-virtual { v0, v12 }, Landroid/view/animation/TranslateAnimation;->setFillEnabled(Z)V
  .line 409
    invoke-virtual { v0, v12 }, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V
  .line 410
    invoke-virtual { v11 }, Landroid/view/View;->clearAnimation()V
  .line 411
    invoke-virtual { v11, v0 }, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    invoke-static { v10 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v9, v2 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    goto/16 :L1
  :L5
  .line 386
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-ge p1, v0, :L8
    if-lt v9, p1, :L8
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-ge v9, v0, :L8
  .line 387
    add-int/lit8 v0, v9, 1
    move v10, v0
    goto/16 :L3
  :L6
  .line 415
    return-void
  :L7
    move v0, v9
    goto :L4
  :L8
    move v10, v9
    goto/16 :L3
.end method

.method protected clampScroll()V
  .registers 5
  .prologue
    const/4 v3, 0
    const/4 v2, 0
  .line 458
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getMaxScroll()I
    move-result v0
  .line 459
    invoke-static { v0, v3 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 460
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    if-gez v1, :L2
  .line 461
    iget-boolean v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
    if-nez v0, :L1
  .line 462
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  :L0
  .line 475
    return-void
  :L1
  .line 464
    iput v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 465
    iput v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    goto :L0
  :L2
  .line 467
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    if-le v1, v0, :L0
  .line 468
    iget-boolean v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
    if-nez v1, :L3
  .line 469
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    sub-int/2addr v0, v2
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    goto :L0
  :L3
  .line 471
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 472
    iput v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    goto :L0
.end method

.method protected getChildDrawingOrder(II)I
  .registers 5
  .prologue
  .line 165
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    const/4 v1, -1
    if-ne v0, v1, :L1
  :L0
  .line 171
    return p2
  :L1
  .line 167
    add-int/lit8 v0, p1, -1
    if-ne p2, v0, :L2
  .line 168
    iget p2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    goto :L0
  :L2
  .line 169
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-lt p2, v0, :L0
  .line 170
    add-int/lit8 p2, p2, 1
    goto :L0
.end method

.method protected getColumnFromCoor(I)I
  .registers 6
  .prologue
  .line 185
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    sub-int v1, p1, v0
  .line 186
    const/4 v0, 0
  :L0
    if-lez v1, :L3
  .line 187
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    if-ge v1, v2, :L2
  :L1
  .line 191
    return v0
  :L2
  .line 189
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    add-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 186
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 191
    const/4 v0, -1
    goto :L1
.end method

.method protected getCoorFromIndex(I)Landroid/graphics/Point;
  .registers 8
  .prologue
  .line 228
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    rem-int v0, p1, v0
  .line 229
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    div-int v1, p1, v1
  .line 230
    new-instance v2, Landroid/graphics/Point;
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    div-int/lit8 v3, v3, 2
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    iget v5, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    div-int/lit8 v5, v5, 2
    add-int/2addr v4, v5
    mul-int/2addr v0, v4
    add-int/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    div-int/lit8 v3, v3, 2
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    iget v5, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    div-int/lit8 v5, v5, 2
    add-int/2addr v4, v5
    mul-int/2addr v1, v4
    add-int/2addr v1, v3
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    sub-int/2addr v1, v3
    invoke-direct { v2, v0, v1 }, Landroid/graphics/Point;-><init>(II)V
    return-object v2
.end method

.method public getIndexFromCoor(II)I
  .registers 7
  .prologue
    const/4 v0, -1
  .line 175
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getColumnFromCoor(I)I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    add-int/2addr v2, p2
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getRowFromCoor(I)I
    move-result v2
  .line 176
    if-eq v1, v0, :L0
    if-ne v2, v0, :L1
  :L0
  .line 181
    return v0
  :L1
  .line 178
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    mul-int/2addr v2, v3
    add-int/2addr v1, v2
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L0
    move v0, v1
  .line 181
    goto :L0
.end method

.method public getIndexOf(Landroid/view/View;)I
  .registers 4
  .prologue
  .line 235
    const/4 v0, 0
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 236
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-ne v1, p1, :L2
  :L1
  .line 238
    return v0
  :L2
  .line 235
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 238
    const/4 v0, -1
    goto :L1
.end method

.method public getLastIndex()I
  .registers 3
  .prologue
  .line 484
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastX:I
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getIndexFromCoor(II)I
    move-result v0
    return v0
.end method

.method protected getMaxScroll()I
  .registers 5
  .prologue
  .line 478
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v0
    int-to-double v0, v0
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    int-to-double v2, v2
    div-double/2addr v0, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    mul-int/2addr v1, v0
    add-int/lit8 v0, v0, 1
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    mul-int/2addr v0, v2
    add-int/2addr v0, v1
  .line 479
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getHeight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 480
    return v0
.end method

.method protected getRowFromCoor(I)I
  .registers 6
  .prologue
  .line 195
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    sub-int v1, p1, v0
  .line 196
    const/4 v0, 0
  :L0
    if-lez v1, :L3
  .line 197
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    if-ge v1, v2, :L2
  :L1
  .line 201
    return v0
  :L2
  .line 199
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    add-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 196
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 201
    const/4 v0, -1
    goto :L1
.end method

.method protected getTargetFromCoor(II)I
  .registers 6
  .prologue
    const/4 v1, -1
  .line 205
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    add-int/2addr v0, p2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getRowFromCoor(I)I
    move-result v0
    if-ne v0, v1, :L1
  :L0
  .line 224
    return v1
  :L1
  .line 208
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    div-int/lit8 v0, v0, 4
    sub-int v0, p1, v0
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getIndexFromCoor(II)I
    move-result v2
  .line 209
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    div-int/lit8 v0, v0, 4
    add-int/2addr v0, p1
    invoke-virtual { p0, v0, p2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getIndexFromCoor(II)I
    move-result v0
  .line 210
    if-ne v2, v1, :L2
    if-eq v0, v1, :L0
  :L2
  .line 213
    if-eq v2, v0, :L0
  .line 217
    if-le v0, v1, :L4
  :L3
  .line 221
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-ge v1, v0, :L5
  .line 222
    add-int/lit8 v1, v0, -1
    goto :L0
  :L4
  .line 219
    if-le v2, v1, :L6
  .line 220
    add-int/lit8 v0, v2, 1
    goto :L3
  :L5
    move v1, v0
  .line 224
    goto :L0
  :L6
    move v0, v1
    goto :L3
.end method

.method public onClick(Landroid/view/View;)V
  .registers 8
  .prologue
  .line 243
    iget-boolean v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->enabled:Z
    if-eqz v0, :L1
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->secondaryOnClickListener:Landroid/view/View$OnClickListener;
    if-eqz v0, :L0
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->secondaryOnClickListener:Landroid/view/View$OnClickListener;
    invoke-interface { v0, p1 }, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
  :L0
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;
    if-eqz v0, :L1
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;
    const/4 v1, 0
  .line 248
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLastIndex()I
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLastIndex()I
    move-result v3
  .line 249
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLastIndex()I
    move-result v4
    iget v5, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    div-int/2addr v4, v5
    int-to-long v4, v4
  .line 247
    invoke-interface/range { v0 .. v5 }, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  :L1
  .line 251
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 14
  .prologue
  .line 130
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v1
  .line 131
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L2
  .line 132
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 133
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L1
  .line 134
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getCoorFromIndex(I)Landroid/graphics/Point;
    move-result-object v3
  .line 135
    iget v4, v3, Landroid/graphics/Point;->x:I
    iget v5, v3, Landroid/graphics/Point;->y:I
    iget v6, v3, Landroid/graphics/Point;->x:I
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v7
    add-int/2addr v6, v7
    iget v3, v3, Landroid/graphics/Point;->y:I
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    add-int/2addr v3, v7
    invoke-virtual { v2, v4, v5, v6, v3 }, Landroid/view/View;->layout(IIII)V
  :L1
  .line 131
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 138
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v0, 0
  .line 264
    iget-boolean v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->enabled:Z
    if-nez v2, :L1
  :L0
  .line 273
    return v0
  :L1
  .line 266
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLastIndex()I
    move-result v2
  .line 267
    const/4 v3, -1
    if-eq v2, v3, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    if-eq v2, v3, :L0
  .line 268
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->toggleAddDelete(Z)V
  .line 269
    iput v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
  .line 270
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->animateDragged()V
    move v0, v1
  .line 271
    goto :L0
.end method

.method protected onMeasure(II)V
  .registers 9
  .prologue
  .line 143
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 144
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    add-int/lit8 v1, v1, -1
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
    mul-int/2addr v1, v2
    sub-int/2addr v0, v1
  .line 146
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
    int-to-float v1, v1
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
  .line 149
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v1
  .line 150
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L2
  .line 151
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 152
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 153
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 154
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 155
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-eq v4, v5, :L1
  .line 156
    iget v4, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/high16 v5, 0x40000000
    invoke-static { v4, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/high16 v5, 0x80000000
  .line 157
    invoke-static { v3, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 156
    invoke-virtual { p0, v2, v4, v3 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->measureChild(Landroid/view/View;II)V
  :L1
  .line 150
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 160
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->onMeasure(II)V
  .line 161
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const/4 v1, 1
    const/4 v6, 0
    const/4 v10, -1
  .line 277
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 278
    and-int/lit16 v0, v0, 255
    packed-switch v0, :L16
  :L0
  .line 350
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-eq v0, v10, :L15
  :L1
  .line 352
    return v1
  :L2
  .line 280
    iput-boolean v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->enabled:Z
  .line 281
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastX:I
  .line 282
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
  .line 283
    iput-boolean v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
    goto :L0
  :L3
  .line 286
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    float-to-int v2, v2
    sub-int v7, v0, v2
  .line 287
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-eq v0, v10, :L6
  .line 289
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    float-to-int v2, v2
  .line 290
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    mul-int/lit8 v3, v3, 3
    div-int/lit8 v3, v3, 4
    sub-int v3, v0, v3
    iget v4, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    mul-int/lit8 v4, v4, 3
    div-int/lit8 v4, v4, 4
    sub-int v4, v2, v4
  .line 291
    iget v5, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    iget v8, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    mul-int/lit8 v8, v8, 3
    div-int/lit8 v8, v8, 2
    add-int/2addr v8, v3
    iget v9, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    mul-int/lit8 v9, v9, 3
    div-int/lit8 v9, v9, 2
    add-int/2addr v9, v4
    invoke-virtual { v5, v3, v4, v8, v9 }, Landroid/view/View;->layout(IIII)V
  .line 295
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getTargetFromCoor(II)I
    move-result v3
  .line 297
    invoke-virtual { p0, v0, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getIndexFromCoor(II)I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ne v0, v2, :L4
  .line 298
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    const/high16 v2, 0xffff0000
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 299
    iput-boolean v1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
    goto :L0
  :L4
  .line 302
    iput-boolean v6, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
  .line 303
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    const-string v2, "#AA222222"
    invoke-static { v2 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 305
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    if-eq v0, v3, :L5
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-eq v3, v0, :L5
  .line 306
    if-eq v3, v10, :L5
  .line 307
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->animateGap(I)V
  .line 308
    iput v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
  :L5
  .line 318
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastX:I
  .line 319
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastY:I
  .line 320
    int-to-float v0, v7
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastDelta:F
    goto/16 :L0
  :L6
  .line 312
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
    add-int/2addr v0, v7
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 313
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->clampScroll()V
  .line 314
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    const/4 v2, 4
    if-le v0, v2, :L7
  .line 315
    iput-boolean v6, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->enabled:Z
  :L7
  .line 316
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLeft()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getTop()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getRight()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getBottom()I
    move-result v5
    move-object v0, p0
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onLayout(ZIIII)V
    goto :L5
  :L8
  .line 323
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    if-eq v0, v10, :L14
  .line 324
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->toggleAddDelete(Z)V
  .line 325
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 326
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    if-eq v2, v10, :L13
    iget-boolean v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
    if-nez v2, :L13
  .line 327
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->reorderChildren(Z)V
  :L9
  .line 332
    invoke-virtual { v0 }, Landroid/view/View;->clearAnimation()V
  .line 333
    instance-of v2, v0, Landroid/widget/ImageView;
    if-eqz v2, :L10
  .line 334
    check-cast v0, Landroid/widget/ImageView;
    const/16 v2, 255
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setAlpha(I)V
  :L10
  .line 335
    iget-boolean v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
    if-eqz v0, :L11
  .line 336
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
  .line 337
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->removeViewAt(I)V
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onRearrangeListener:Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-interface { v0, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;->onDelete(I)V
  .line 339
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->reorderChildren(Z)V
  :L11
  .line 341
    iput v10, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
  .line 342
    iput v10, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
  :L12
  .line 346
    iput-boolean v6, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->touching:Z
  .line 347
    iput-boolean v6, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->isDelete:Z
    goto/16 :L0
  :L13
  .line 329
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getCoorFromIndex(I)Landroid/graphics/Point;
    move-result-object v2
  .line 330
    iget v3, v2, Landroid/graphics/Point;->x:I
    iget v4, v2, Landroid/graphics/Point;->y:I
    iget v5, v2, Landroid/graphics/Point;->x:I
    iget v7, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childWidth:I
    add-int/2addr v5, v7
    iget v2, v2, Landroid/graphics/Point;->y:I
    iget v7, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
    add-int/2addr v2, v7
    invoke-virtual { v0, v3, v4, v5, v2 }, Landroid/view/View;->layout(IIII)V
    goto :L9
  :L14
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->handler:Landroid/os/Handler;
    iget-object v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->updateTask:Ljava/lang/Runnable;
    invoke-virtual { v0, v2 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    goto :L12
  :L15
    move v1, v6
  .line 352
    goto/16 :L1
  .line 278
  :L16
  .packed-switch 0
    :L2
    :L8
    :L3
  .end packed-switch
.end method

.method public removeViewAt(I)V
  .registers 3
  .prologue
  .line 124
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->removeViewAt(I)V
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  .line 126
    return-void
.end method

.method protected reorderChildren(Z)V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onRearrangeListener:Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onRearrangeListener:Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;
    iget v2, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    invoke-interface { v0, v2, v3 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;->onRearrange(II)V
  :L0
  .line 420
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    move v0, v1
  :L1
  .line 421
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v3
    if-ge v0, v3, :L2
  .line 422
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->clearAnimation()V
  .line 423
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 421
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 425
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->removeAllViews()V
  :L3
  .line 426
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    if-eq v0, v3, :L6
  .line 427
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ne v0, v3, :L4
  .line 430
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 431
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    goto :L3
  :L4
  .line 432
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    if-ge v0, v3, :L5
  .line 434
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    add-int/lit8 v3, v3, 1
    invoke-static { v2, v0, v3 }, Ljava/util/Collections;->swap(Ljava/util/List;II)V
  .line 435
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    goto :L3
  :L5
  .line 436
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->lastTarget:I
    if-le v0, v3, :L3
  .line 438
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    iget v3, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    add-int/lit8 v3, v3, -1
    invoke-static { v2, v0, v3 }, Ljava/util/Collections;->swap(Ljava/util/List;II)V
  .line 439
    iget v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->dragged:I
    goto :L3
  :L6
  .line 441
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L7
  .line 442
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->newPositions:Ljava/util/ArrayList;
    const/4 v3, -1
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v0, v1, v3 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 443
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->addView(Landroid/view/View;)V
  .line 441
    add-int/lit8 v1, v1, 1
    goto :L6
  :L7
  .line 445
    const/4 v1, 1
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getLeft()I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getTop()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getRight()I
    move-result v4
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getBottom()I
    move-result v5
    move-object v0, p0
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onLayout(ZIIII)V
  .line 446
    return-void
.end method

.method public scrollToBottom()V
  .registers 2
  .prologue
  .line 453
    const v0, 2147483647
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 454
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->clampScroll()V
  .line 455
    return-void
.end method

.method public scrollToTop()V
  .registers 2
  .prologue
  .line 449
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->scroll:I
  .line 450
    return-void
.end method

.method public setCellGap(I)V
  .registers 2
  .prologue
  .line 80
    iput p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->cellGap:I
  .line 81
    return-void
.end method

.method public setCellHeight(I)V
  .registers 2
  .prologue
  .line 76
    iput p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->childHeight:I
  .line 77
    return-void
.end method

.method public setColumnCount(I)V
  .registers 2
  .prologue
  .line 72
    iput p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->colCount:I
  .line 73
    return-void
.end method

.method protected setListeners()V
  .registers 1
  .prologue
  .line 58
    invoke-virtual { p0, p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 59
    invoke-super { p0, p0 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 60
    invoke-virtual { p0, p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 61
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 2
  .prologue
  .line 85
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->secondaryOnClickListener:Landroid/view/View$OnClickListener;
  .line 86
    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .registers 2
  .prologue
  .line 492
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onItemClickListener:Landroid/widget/AdapterView$OnItemClickListener;
  .line 493
    return-void
.end method

.method public setOnRearrangeListener(Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;)V
  .registers 2
  .prologue
  .line 488
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->onRearrangeListener:Lcom/techno/technoui/settings/interfaces/QsDragGrid$OnRearrangeListener;
  .line 489
    return-void
.end method

.method toggleAddDelete(Z)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 254
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 255
    if-eqz p1, :L2
    const-string v0, "qs_cm_menu_delete"
  :L0
  .line 256
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "drawable"
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v0, v3, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
  .line 257
    if-eqz p1, :L3
    const-string v0, "Delete"
    move-object v1, v0
  :L1
  .line 258
    invoke-virtual { p0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/settings/interfaces/QsDragGrid;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    const-string v3, "tile_textview"
    invoke-virtual { v0, v3 }, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 259
    invoke-virtual { v0, v4, v2, v4, v4 }, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
  .line 260
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 261
    return-void
  :L2
  .line 255
    const-string v0, "qs_cm_menu_add"
    goto :L0
  :L3
  .line 257
    const-string v0, "Add"
    move-object v1, v0
    goto :L1
.end method
