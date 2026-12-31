.class public final Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;
.super Landroid/graphics/drawable/Drawable;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Chevron"
.end annotation

.field final d:F

.field final p:Landroid/graphics/Paint;

.method constructor <init>(F)V
  .registers 4
  .prologue
  .line 969
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 966
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
  .line 970
    iput p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->d:F
  .line 971
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 972
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 973
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    const/high16 v1, 0x40200000
    mul-float/2addr v1, p1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 974
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 975
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 8
  .prologue
    const v5, 1052938076
  .line 989
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    int-to-float v0, v0
  .line 990
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/Rect;->height()I
    move-result v1
    int-to-float v1, v1
  .line 991
    new-instance v2, Landroid/graphics/Path;
    invoke-direct { v2 }, Landroid/graphics/Path;-><init>()V
  .line 992
    const v3, 1045220557
    mul-float/2addr v3, v0
    mul-float v4, v1, v5
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 993
    const/high16 v3, 0x3f000000
    mul-float/2addr v3, v0
    const v4, 1059984507
    mul-float/2addr v4, v1
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 994
    const v3, 1061997773
    mul-float/2addr v0, v3
    mul-float/2addr v1, v5
    invoke-virtual { v2, v0, v1 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 995
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 996
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 997
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v0 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 998
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 999
    return-void
.end method

.method public getIntrinsicHeight()I
  .registers 3
  .prologue
  .line 984
    const/high16 v0, 0x41c00000
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->d:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 3
  .prologue
  .line 979
    const/high16 v0, 0x41c00000
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->d:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 1013
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 1003
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 1004
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .prologue
  .line 1008
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Chevron;->p:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 1009
    return-void
.end method
