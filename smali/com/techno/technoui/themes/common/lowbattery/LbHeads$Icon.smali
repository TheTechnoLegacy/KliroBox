.class public final Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;
.super Landroid/graphics/drawable/Drawable;
.source "LbHeads.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/lowbattery/LbHeads;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Icon"
.end annotation

.field final paint:Landroid/graphics/Paint;

.field final path:Landroid/graphics/Path;

.method constructor <init>(I)V
  .registers 9
  .prologue
    const/high16 v2, 0x40000000
    const/high16 v6, 0x41f00000
    const/high16 v5, 0x41d00000
    const/high16 v4, 0x41b00000
    const/high16 v3, 0x40c00000
  .line 210
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 208
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
  .line 209
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->paint:Landroid/graphics/Paint;
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;
    invoke-virtual { v0, v1 }, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0, v6, v3 }, Landroid/graphics/Path;->moveTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0, v6, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x41900000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x41900000
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x41200000
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x41200000
    const/high16 v2, 0x42380000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x42180000
    const/high16 v2, 0x42380000
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x42180000
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->close()V
  .line 215
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x42140000
    invoke-virtual { v0, v5, v1 }, Landroid/graphics/Path;->moveTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x42140000
    invoke-virtual { v0, v4, v1 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x42040000
    invoke-virtual { v0, v4, v1 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x42040000
    invoke-virtual { v0, v5, v1 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->close()V
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0, v5, v6 }, Landroid/graphics/Path;->moveTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0, v4, v6 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x41700000
    invoke-virtual { v0, v4, v1 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    const/high16 v1, 0x41700000
    invoke-virtual { v0, v5, v1 }, Landroid/graphics/Path;->lineTo(FF)V
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->close()V
  .line 217
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 7
  .prologue
    const/high16 v4, 0x42400000
  .line 219
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 220
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 221
    iget v2, v0, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    iget v3, v0, Landroid/graphics/Rect;->top:I
    int-to-float v3, v3
    invoke-virtual { p1, v2, v3 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 222
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v2, v4
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v4
    invoke-virtual { p1, v2, v0 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 223
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->path:Landroid/graphics/Path;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 224
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 225
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 228
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .prologue
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .prologue
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/common/lowbattery/LbHeads$Icon;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
    return-void
.end method
