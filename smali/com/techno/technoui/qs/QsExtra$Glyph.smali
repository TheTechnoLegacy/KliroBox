.class final Lcom/techno/technoui/qs/QsExtra$Glyph;
.super Landroid/graphics/drawable/Drawable;
.source "QsExtra.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/qs/QsExtra;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Glyph"
.end annotation


# instance fields
.field final g:Ljava/lang/String;

.field final p:Landroid/graphics/Paint;

.field final size:I


# direct methods
.method constructor <init>(Ljava/lang/String;F)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 364
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 361
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    .line 365
    iput-object p1, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->g:Ljava/lang/String;

    .line 366
    const/high16 v0, 0x42100000    # 36.0f

    mul-float/2addr v0, p2

    float-to-int v0, v0

    iput v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->size:I

    .line 367
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 368
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 369
    iget-object v1, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v2, :cond_0

    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->size:I

    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    :goto_0
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 370
    return-void

    .line 369
    :cond_0
    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->size:I

    int-to-float v0, v0

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v0, v2

    goto :goto_0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 5

    .prologue
    .line 374
    invoke-virtual {p0}, Lcom/techno/technoui/qs/QsExtra$Glyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 375
    iget-object v1, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->g:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    iget-object v3, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    iget-object v4, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget-object v3, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 376
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .prologue
    .line 385
    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .prologue
    .line 380
    iget v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 400
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .prologue
    .line 390
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 391
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .prologue
    .line 395
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 396
    return-void
.end method
