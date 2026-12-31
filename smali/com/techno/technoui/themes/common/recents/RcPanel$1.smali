.class public Lcom/techno/technoui/themes/common/recents/RcPanel$1;
.super Landroid/graphics/drawable/Drawable;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;->layers(Landroid/graphics/Bitmap;Landroid/graphics/drawable/GradientDrawable;)Landroid/graphics/drawable/Drawable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final pt:Landroid/graphics/Paint;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.method constructor <init>(Landroid/graphics/Bitmap;)V
  .registers 4
  .prologue
  .line 82
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->val$b:Landroid/graphics/Bitmap;
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 83
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->pt:Landroid/graphics/Paint;
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 9
  .prologue
    const/high16 v6, 0x40000000
    const/4 v5, 0
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 88
    sget v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->scrW:I
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->val$b:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    sget v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->scrH:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->val$b:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 89
    sget v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->scrW:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->val$b:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v1
    sub-float/2addr v2, v3
    div-float/2addr v2, v6
  .line 90
    sget v3, Lcom/techno/technoui/themes/common/recents/RcPanel;->scrH:I
    int-to-float v3, v3
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->val$b:Landroid/graphics/Bitmap;
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v1
    sub-float/2addr v3, v4
    div-float/2addr v3, v6
    sget v4, Lcom/techno/technoui/themes/common/recents/RcPanel;->offY:I
    int-to-float v4, v4
    sub-float/2addr v3, v4
  .line 91
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 92
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z
  .line 93
    invoke-virtual { p1, v2, v3 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 94
    invoke-virtual { p1, v1, v1 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->val$b:Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$1;->pt:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v5, v5, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 96
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 97
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 109
    const/4 v0, -1
    return v0
.end method

.method public setAlpha(I)V
  .registers 2
  .prologue
  .line 101
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 105
    return-void
.end method
