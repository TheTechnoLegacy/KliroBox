.class public final Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;
.super Landroid/graphics/drawable/Drawable;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Ico"
.end annotation

.field final f:Landroid/graphics/Paint;

.field final id:I

.field final s:Landroid/graphics/Paint;

.field final size:I

.method constructor <init>(IF)V
  .registers 6
  .prologue
    const/4 v2, 1
    const/4 v1, -1
  .line 351
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 347
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
  .line 348
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
  .line 352
    iput p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->id:I
  .line 353
    const/high16 v0, 0x42200000
    mul-float/2addr v0, p2
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->size:I
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 358
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 12
  .prologue
    const/high16 v1, 0x41700000
    const/high16 v7, 0x40400000
    const/high16 v6, 0x42200000
    const/high16 v9, 0x41000000
    const/high16 v8, 0x41c00000
  .line 362
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 363
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 0x42400000
    div-float/2addr v2, v3
  .line 364
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 365
    invoke-virtual { v0 }, Landroid/graphics/Rect;->exactCenterX()F
    move-result v3
    mul-float v4, v8, v2
    sub-float/2addr v3, v4
    invoke-virtual { v0 }, Landroid/graphics/Rect;->exactCenterY()F
    move-result v0
    mul-float v4, v8, v2
    sub-float/2addr v0, v4
    invoke-virtual { p1, v3, v0 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 366
    invoke-virtual { p1, v2, v2 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { v0, v7 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 368
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->id:I
    packed-switch v0, :L16
  :L0
  .line 443
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 444
    return-void
  :L1
  .line 370
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 371
    const/high16 v2, 0x40a00000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->moveTo(FF)V
    const/high16 v1, 0x42040000
    const/high16 v2, 0x40a00000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    const/high16 v1, 0x41e80000
    const/high16 v2, 0x41880000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    const/high16 v1, 0x41980000
    const/high16 v2, 0x41880000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    invoke-virtual { v0 }, Landroid/graphics/Path;->close()V
  .line 372
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 373
    new-instance v0, Landroid/graphics/RectF;
    const/high16 v1, 0x41980000
    const/high16 v2, 0x41a00000
    const/high16 v3, 0x41e80000
    const/high16 v4, 0x422c0000
    invoke-direct { v0, v1, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v1, 0x40000000
    const/high16 v2, 0x40000000
    iget-object v3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    goto :L0
  :L2
  .line 377
    const/high16 v0, 0x41800000
    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v8, v0, v2 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 378
    const/high16 v2, 0x41ac0000
    const/high16 v3, 0x42040000
    const/high16 v4, 0x41d40000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    goto :L0
  :L3
  .line 381
    const/high16 v0, 0x41880000
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v8, v0, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 382
    const/high16 v4, 0x41400000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v8
    move v2, v8
    move v3, v8
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 383
    const/high16 v3, 0x42040000
    const/high16 v4, 0x41e80000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v8
    move v2, v8
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L0
  :L4
  .line 386
    const/high16 v0, 0x42040000
    const/high16 v1, 0x40600000
    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v0, v1, v2 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 387
    const/16 v0, 9
    move v6, v0
  :L5
    const/16 v0, 21
    if-gt v6, v0, :L0
  .line 388
    new-instance v1, Landroid/graphics/RectF;
    rsub-int/lit8 v0, v6, 24
    int-to-float v0, v0
    rsub-int/lit8 v2, v6, 33
    int-to-float v2, v2
    add-int/lit8 v3, v6, 24
    int-to-float v3, v3
    add-int/lit8 v4, v6, 33
    int-to-float v4, v4
    invoke-direct { v1, v0, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0x43610000
    const/high16 v3, 0x42b40000
    const/4 v4, 0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 387
    add-int/lit8 v0, v6, 6
    move v6, v0
    goto :L5
  :L6
  .line 392
    new-instance v0, Landroid/graphics/RectF;
    const/high16 v1, 0x41200000
    const/high16 v2, 0x40c00000
    const/high16 v3, 0x41f00000
    const/high16 v4, 0x42280000
    invoke-direct { v0, v1, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v7, v7, v1 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 393
    const/4 v0, 6
    move v6, v0
  :L7
    const/16 v0, 12
    if-gt v6, v0, :L0
  .line 394
    new-instance v1, Landroid/graphics/RectF;
    rsub-int/lit8 v0, v6, 30
    int-to-float v0, v0
    rsub-int/lit8 v2, v6, 24
    int-to-float v2, v2
    add-int/lit8 v3, v6, 30
    int-to-float v3, v3
    add-int/lit8 v4, v6, 24
    int-to-float v4, v4
    invoke-direct { v1, v0, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0xc2340000
    const/high16 v3, 0x42b40000
    const/4 v4, 0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 393
    add-int/lit8 v0, v6, 6
    move v6, v0
    goto :L7
  :L8
  .line 398
    const/high16 v2, 0x41900000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v9
    move v3, v9
    move v4, v9
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const/high16 v3, 0x41900000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v9
    move v2, v9
    move v4, v9
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 399
    const/high16 v1, 0x41f00000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v2, v9
    move v3, v6
    move v4, v9
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const/high16 v4, 0x41900000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v6
    move v2, v9
    move v3, v6
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 400
    const/high16 v2, 0x41f00000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v9
    move v3, v9
    move v4, v6
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const/high16 v3, 0x41900000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v9
    move v2, v6
    move v4, v6
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 401
    const/high16 v1, 0x41f00000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v2, v6
    move v3, v6
    move v4, v6
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const/high16 v4, 0x41f00000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v6
    move v2, v6
    move v3, v6
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 402
    const/high16 v1, 0x41900000
    const/high16 v2, 0x41900000
    const/high16 v3, 0x41f00000
    const/high16 v4, 0x41f00000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L9
  .line 405
    new-instance v0, Landroid/graphics/RectF;
    const/high16 v2, 0x41300000
    const/high16 v3, 0x41a80000
    const/high16 v4, 0x42140000
    const/high16 v5, 0x42280000
    invoke-direct { v0, v2, v3, v4, v5 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v7, v7, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 406
    new-instance v3, Landroid/graphics/RectF;
    const/high16 v0, 0x41800000
    const/high16 v2, 0x40e00000
    const/high16 v4, 0x42000000
    const/high16 v5, 0x41b80000
    invoke-direct { v3, v0, v2, v4, v5 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v4, 0x43340000
    const/high16 v5, 0x43340000
    const/4 v6, 0
    iget-object v7, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v2, p1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 407
    const/high16 v3, 0x41800000
    const/high16 v5, 0x41800000
    const/high16 v6, 0x41b00000
    iget-object v7, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v2, p1
    move v4, v1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 408
    const/high16 v3, 0x42000000
    const/high16 v5, 0x42000000
    const/high16 v6, 0x41b00000
    iget-object v7, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v2, p1
    move v4, v1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L10
  .line 411
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v0, 0x41200000
    const/high16 v2, 0x41400000
    const/high16 v3, 0x42180000
    invoke-direct { v1, v0, v2, v3, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0xc2700000
    const/high16 v3, 0x43960000
    const/4 v4, 0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 412
    const/high16 v2, 0x40c00000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v8
    move v3, v8
    move v4, v8
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L11
  .line 415
    const/high16 v0, 0x41880000
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v8, v0, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 416
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v8, v9, v0 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L12
  .line 419
    new-instance v0, Landroid/graphics/RectF;
    const/high16 v2, 0x41100000
    const/high16 v3, 0x41800000
    const/high16 v4, 0x42040000
    invoke-direct { v0, v2, v3, v4, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v7, v7, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 420
    new-instance v3, Landroid/graphics/RectF;
    const/high16 v0, 0x41d80000
    const/high16 v2, 0x41a00000
    const/high16 v4, 0x42240000
    const/high16 v5, 0x42080000
    invoke-direct { v3, v0, v2, v4, v5 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v4, 0xc2b40000
    const/high16 v5, 0x43340000
    const/4 v6, 0
    iget-object v7, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v2, p1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 421
    const/high16 v2, 0x40a00000
    const/high16 v4, 0x41300000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v3, v1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 422
    const/high16 v1, 0x41b00000
    const/high16 v2, 0x40a00000
    const/high16 v3, 0x41b00000
    const/high16 v4, 0x41300000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 423
    const/high16 v2, 0x422c0000
    const/high16 v3, 0x42080000
    const/high16 v4, 0x422c0000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v9
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L13
  .line 426
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v0, 0x41100000
    const/high16 v2, 0x41100000
    const/high16 v3, 0x421c0000
    const/high16 v4, 0x421c0000
    invoke-direct { v1, v0, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0xc2700000
    const/high16 v3, 0x43160000
    const/4 v4, 0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 427
    new-instance v1, Landroid/graphics/RectF;
    const/high16 v0, 0x41100000
    const/high16 v2, 0x41100000
    const/high16 v3, 0x421c0000
    const/high16 v4, 0x421c0000
    invoke-direct { v1, v0, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0x42f00000
    const/high16 v3, 0x43160000
    const/4 v4, 0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 428
    const/high16 v1, 0x42100000
    const/high16 v2, 0x40e00000
    const/high16 v3, 0x42100000
    const/high16 v4, 0x41880000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const/high16 v1, 0x42100000
    const/high16 v2, 0x41880000
    const/high16 v3, 0x41d00000
    const/high16 v4, 0x41880000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 429
    const/high16 v1, 0x41400000
    const/high16 v2, 0x42240000
    const/high16 v3, 0x41400000
    const/high16 v4, 0x41f80000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const/high16 v1, 0x41400000
    const/high16 v2, 0x41f80000
    const/high16 v3, 0x41b00000
    const/high16 v4, 0x41f80000
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto/16 :L0
  :L14
  .line 432
    const/high16 v0, 0x41800000
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v8, v0, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 433
    new-instance v1, Landroid/graphics/RectF;
    invoke-direct { v1, v9, v9, v6, v6 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0x42b40000
    const/high16 v3, 0x43340000
    const/4 v4, 1
    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    goto/16 :L0
  :L15
  .line 436
    new-instance v0, Landroid/graphics/RectF;
    const/high16 v2, 0x40c00000
    const/high16 v3, 0x41600000
    const/high16 v4, 0x42280000
    const/high16 v5, 0x42180000
    invoke-direct { v0, v2, v3, v4, v5 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v2, 0x40800000
    const/high16 v3, 0x40800000
    iget-object v4, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v2, v3, v4 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 437
    const/high16 v3, 0x41800000
    const/high16 v4, 0x41100000
    const/high16 v5, 0x42000000
    iget-object v7, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    move-object v2, p1
    move v6, v1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    const/high16 v1, 0xff000000
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 439
    const/high16 v0, 0x41d00000
    const/high16 v1, 0x40e00000
    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v0, v1, v2 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 440
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
    goto/16 :L0
  .line 368
  :L16
  .packed-switch 11
    :L1
    :L0
    :L2
    :L3
    :L4
    :L6
    :L0
    :L8
    :L9
    :L10
    :L11
    :L12
    :L13
    :L14
    :L15
  .end packed-switch
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 453
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->size:I
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .prologue
  .line 448
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->size:I
    return v0
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 470
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 458
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 459
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 460
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .prologue
  .line 464
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->f:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 465
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Ico;->s:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 466
    return-void
.end method
