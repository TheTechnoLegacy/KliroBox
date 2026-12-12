.class final Lcom/techno/technoui/qs/QsExtra$Ico;
.super Landroid/graphics/drawable/Drawable;
.source "QsExtra.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/qs/QsExtra;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ico"
.end annotation


# instance fields
.field final f:Landroid/graphics/Paint;

.field final id:I

.field final s:Landroid/graphics/Paint;

.field final size:I


# direct methods
.method constructor <init>(IF)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, -0x1

    .line 264
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 260
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    .line 261
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    .line 265
    iput p1, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->id:I

    .line 266
    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr v0, p2

    float-to-int v0, v0

    iput v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->size:I

    .line 267
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 268
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 269
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 270
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 271
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .prologue
    const/high16 v2, 0x41900000    # 18.0f

    const/high16 v11, 0x41f00000    # 30.0f

    const/high16 v10, 0x41000000    # 8.0f

    const/high16 v9, 0x42200000    # 40.0f

    const/high16 v1, 0x41c00000    # 24.0f

    .line 275
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsExtra$Ico;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 276
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42400000    # 48.0f

    div-float/2addr v3, v4

    .line 277
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 278
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v4

    mul-float v5, v1, v3

    sub-float/2addr v4, v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    mul-float v5, v1, v3

    sub-float/2addr v0, v5

    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 279
    invoke-virtual {p1, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 280
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 281
    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->id:I

    packed-switch v0, :pswitch_data_0

    .line 328
    :cond_0
    :goto_0
    :pswitch_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 329
    return-void

    .line 283
    :pswitch_1
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 284
    const/high16 v1, 0x41700000    # 15.0f

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v1, 0x42040000    # 33.0f

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x41e80000    # 29.0f

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x41980000    # 19.0f

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 285
    iget-object v1, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 286
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41980000    # 19.0f

    const/high16 v2, 0x41a00000    # 20.0f

    const/high16 v3, 0x41e80000    # 29.0f

    const/high16 v4, 0x422c0000    # 43.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, 0x40000000    # 2.0f

    iget-object v3, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 290
    :pswitch_2
    const/high16 v0, 0x41800000    # 16.0f

    iget-object v2, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 291
    const/high16 v1, 0x41700000    # 15.0f

    const/high16 v2, 0x41ac0000    # 21.5f

    const/high16 v3, 0x42040000    # 33.0f

    const/high16 v4, 0x41d40000    # 26.5f

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 294
    :pswitch_3
    const/high16 v0, 0x41880000    # 17.0f

    iget-object v2, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v1, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 295
    const/high16 v4, 0x41400000    # 12.0f

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v1

    move v3, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 296
    const/high16 v3, 0x42040000    # 33.0f

    const/high16 v4, 0x41e80000    # 29.0f

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 299
    :pswitch_4
    const/high16 v0, 0x42040000    # 33.0f

    const/high16 v2, 0x40600000    # 3.5f

    iget-object v3, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 300
    const/16 v0, 0x9

    move v6, v0

    :goto_1
    const/16 v0, 0x15

    if-gt v6, v0, :cond_0

    .line 301
    new-instance v1, Landroid/graphics/RectF;

    rsub-int/lit8 v0, v6, 0x18

    int-to-float v0, v0

    rsub-int/lit8 v2, v6, 0x21

    int-to-float v2, v2

    add-int/lit8 v3, v6, 0x18

    int-to-float v3, v3

    add-int/lit8 v4, v6, 0x21

    int-to-float v4, v4

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x43610000    # 225.0f

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 300
    add-int/lit8 v0, v6, 0x6

    move v6, v0

    goto :goto_1

    .line 305
    :pswitch_5
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v3, 0x42280000    # 42.0f

    invoke-direct {v0, v1, v2, v11, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40400000    # 3.0f

    iget-object v3, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 306
    const/4 v0, 0x6

    move v6, v0

    :goto_2
    const/16 v0, 0xc

    if-gt v6, v0, :cond_0

    .line 307
    new-instance v1, Landroid/graphics/RectF;

    rsub-int/lit8 v0, v6, 0x1e

    int-to-float v0, v0

    rsub-int/lit8 v2, v6, 0x18

    int-to-float v2, v2

    add-int/lit8 v3, v6, 0x1e

    int-to-float v3, v3

    add-int/lit8 v4, v6, 0x18

    int-to-float v4, v4

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, -0x3dcc0000    # -45.0f

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 306
    add-int/lit8 v0, v6, 0x6

    move v6, v0

    goto :goto_2

    .line 311
    :pswitch_6
    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v10

    move v3, v10

    move v4, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v10

    move v5, v10

    move v6, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 312
    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v11

    move v5, v10

    move v6, v9

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v9

    move v5, v10

    move v6, v9

    move v7, v2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 313
    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v10

    move v5, v11

    move v6, v10

    move v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v10

    move v5, v9

    move v6, v2

    move v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 314
    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v11

    move v5, v9

    move v6, v9

    move v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v8, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v9

    move v5, v9

    move v6, v9

    move v7, v11

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 315
    iget-object v6, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    move-object v1, p1

    move v3, v2

    move v4, v11

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 318
    :pswitch_7
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x41300000    # 11.0f

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x42140000    # 37.0f

    const/high16 v4, 0x42280000    # 42.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x40400000    # 3.0f

    iget-object v3, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 319
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v0, 0x41800000    # 16.0f

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x41b80000    # 23.0f

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 320
    const/high16 v1, 0x41800000    # 16.0f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41b00000    # 22.0f

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 321
    const/high16 v1, 0x42000000    # 32.0f

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x41b00000    # 22.0f

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 324
    :pswitch_8
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v0, 0x41200000    # 10.0f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v4, 0x42180000    # 38.0f

    invoke-direct {v3, v0, v2, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, -0x3d900000    # -60.0f

    const/high16 v5, 0x43960000    # 300.0f

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 325
    const/high16 v2, 0x40c00000    # 6.0f

    iget-object v5, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    move-object v0, p1

    move v3, v1

    move v4, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 281
    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_0
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .prologue
    .line 338
    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .prologue
    .line 333
    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 355
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .prologue
    .line 343
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 344
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 345
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .prologue
    .line 349
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->f:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 350
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Ico;->s:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 351
    return-void
.end method
