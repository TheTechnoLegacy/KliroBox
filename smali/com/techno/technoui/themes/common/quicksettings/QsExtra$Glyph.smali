.class public final Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;
.super Landroid/graphics/drawable/Drawable;
.source "QsExtra.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/quicksettings/QsExtra;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Glyph"
.end annotation

.field final g:Ljava/lang/String;

.field final p:Landroid/graphics/Paint;

.field final size:I

.method constructor <init>(Ljava/lang/String;F)V
  .registers 6
  .prologue
    const/4 v2, 1
  .line 479
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 476
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
  .line 480
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->g:Ljava/lang/String;
  .line 481
    const/high16 v0, 0x42100000
    mul-float/2addr v0, p2
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->size:I
  .line 482
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 483
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 484
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    if-le v0, v2, :L1
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->size:I
    int-to-float v0, v0
    const/high16 v2, 0x3f000000
    mul-float/2addr v0, v2
  :L0
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 485
    return-void
  :L1
  .line 484
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->size:I
    int-to-float v0, v0
    const v2, 1063675494
    mul-float/2addr v0, v2
    goto :L0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 7
  .prologue
  .line 489
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 490
    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->g:Ljava/lang/String;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->exactCenterX()F
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/Rect;->exactCenterY()F
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    invoke-virtual { v3 }, Landroid/graphics/Paint;->ascent()F
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    invoke-virtual { v4 }, Landroid/graphics/Paint;->descent()F
    move-result v4
    add-float/2addr v3, v4
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    sub-float/2addr v0, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v2, v0, v3 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 491
    return-void
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 500
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->size:I
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .prologue
  .line 495
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->size:I
    return v0
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 515
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 505
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 506
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .prologue
  .line 510
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsExtra$Glyph;->p:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 511
    return-void
.end method
