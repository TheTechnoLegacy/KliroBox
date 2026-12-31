.class public final Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;
.super Landroid/graphics/drawable/Drawable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "XDraw"
.end annotation

.field final pt:Landroid/graphics/Paint;

.method constructor <init>(I)V
  .registers 5
  .prologue
  .line 776
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 774
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
  .line 777
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 778
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 779
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    const/high16 v1, 0x40000000
    sget v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->density:F
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 780
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 781
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 10
  .prologue
  .line 785
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->getBounds()Landroid/graphics/Rect;
    move-result-object v6
  .line 786
    invoke-virtual { v6 }, Landroid/graphics/Rect;->width()I
    move-result v0
    invoke-virtual { v6 }, Landroid/graphics/Rect;->height()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    int-to-float v0, v0
  .line 787
    const/high16 v1, 0x3e800000
    mul-float v7, v0, v1
  .line 788
    iget v0, v6, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    add-float v1, v0, v7
    iget v0, v6, Landroid/graphics/Rect;->top:I
    int-to-float v0, v0
    add-float v2, v0, v7
    iget v0, v6, Landroid/graphics/Rect;->right:I
    int-to-float v0, v0
    sub-float v3, v0, v7
    iget v0, v6, Landroid/graphics/Rect;->bottom:I
    int-to-float v0, v0
    sub-float v4, v0, v7
    iget-object v5, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 789
    iget v0, v6, Landroid/graphics/Rect;->right:I
    int-to-float v0, v0
    sub-float v1, v0, v7
    iget v0, v6, Landroid/graphics/Rect;->top:I
    int-to-float v0, v0
    add-float v2, v0, v7
    iget v0, v6, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    add-float v3, v0, v7
    iget v0, v6, Landroid/graphics/Rect;->bottom:I
    int-to-float v0, v0
    sub-float v4, v0, v7
    iget-object v5, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 790
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 804
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 794
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 795
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .prologue
  .line 799
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$XDraw;->pt:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 800
    return-void
.end method
