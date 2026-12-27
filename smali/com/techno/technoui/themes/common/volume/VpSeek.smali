.class public Lcom/techno/technoui/themes/common/volume/VpSeek;
.super Landroid/widget/SeekBar;
.source "VpSeek.java"

.field private final dp:F

.field private l51:Z

.field private final prog:Landroid/graphics/Paint;

.field private final track:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 24
    invoke-direct { p0, p1 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
  .line 11
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->track:Landroid/graphics/Paint;
  .line 12
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->prog:Landroid/graphics/Paint;
  .line 25
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
  .line 26
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->track:Landroid/graphics/Paint;
    const v1, -2140772762
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 27
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->prog:Landroid/graphics/Paint;
    const v1, -13388315
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 28
    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
  .catchall { :L0 .. :L5 } :L13
  .catchall { :L7 .. :L12 } :L13
  .registers 12
  .prologue
    const/4 v0, 0
    const/high16 v9, 0x40000000
  .line 39
    monitor-enter p0
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getPaddingLeft()I
    move-result v6
  .line 40
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getPaddingRight()I
    move-result v2
    sub-int v3, v1, v2
  .line 41
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getHeight()I
    move-result v1
    int-to-float v1, v1
    div-float v7, v1, v9
  .line 42
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getMax()I
    move-result v1
  .line 43
    if-gtz v1, :L6
  :L1
  .line 44
    int-to-float v1, v6
    sub-int v2, v3, v6
    int-to-float v2, v2
    mul-float/2addr v0, v2
    add-float v8, v1, v0
  .line 45
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->l51:Z
    if-eqz v0, :L8
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
    mul-float/2addr v0, v9
  :L2
  .line 46
    int-to-float v1, v6
    div-float v2, v0, v9
    sub-float v2, v7, v2
    int-to-float v3, v3
    div-float/2addr v0, v9
    add-float v4, v7, v0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->track:Landroid/graphics/Paint;
    move-object v0, p1
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 47
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->l51:Z
    if-eqz v0, :L9
    iget v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
    mul-float/2addr v0, v9
  :L3
  .line 48
    int-to-float v1, v6
    div-float v2, v0, v9
    sub-float v2, v7, v2
    div-float/2addr v0, v9
    add-float v4, v7, v0
    iget-object v5, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->prog:Landroid/graphics/Paint;
    move-object v0, p1
    move v3, v8
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 49
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 50
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->l51:Z
    if-eqz v1, :L11
  .line 51
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->isPressed()Z
    move-result v0
    if-eqz v0, :L10
    const/high16 v0, 0x41100000
  :L4
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
    mul-float/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->prog:Landroid/graphics/Paint;
    invoke-virtual { p1, v8, v7, v0, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L5
  .line 58
    monitor-exit p0
    return-void
  :L6
  .line 43
    const/high16 v0, 0x3f800000
    const/4 v2, 0
  :L7
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getProgress()I
    move-result v4
    int-to-float v4, v4
    int-to-float v1, v1
    div-float v1, v4, v1
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    goto :L1
  :L8
  .line 45
    const/high16 v0, 0x3f800000
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    goto :L2
  :L9
  .line 47
    const v0, 1079320248
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
    mul-float/2addr v0, v1
    goto :L3
  :L10
  .line 51
    const/high16 v0, 0x40c00000
    goto :L4
  :L11
  .line 52
    if-eqz v0, :L5
  .line 53
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
  .line 54
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 55
    int-to-float v3, v1
    div-float/2addr v3, v9
    sub-float v3, v8, v3
    float-to-int v3, v3
    int-to-float v4, v2
    div-float/2addr v4, v9
    sub-float v4, v7, v4
    float-to-int v4, v4
    int-to-float v5, v1
    div-float/2addr v5, v9
    sub-float v5, v8, v5
    float-to-int v5, v5
    add-int/2addr v1, v5
    int-to-float v5, v2
    div-float/2addr v5, v9
    sub-float v5, v7, v5
    float-to-int v5, v5
    add-int/2addr v2, v5
    invoke-virtual { v0, v3, v4, v1, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 56
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L12
    goto :L5
  :L13
  .line 39
    move-exception v0
    monitor-exit p0
    throw v0
.end method

.method protected declared-synchronized onMeasure(II)V
  .catchall { :L0 .. :L2 } :L5
  .catchall { :L3 .. :L4 } :L5
  .registers 6
  .prologue
  .line 32
    monitor-enter p0
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getThumb()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 33
    if-nez v0, :L3
    const/high16 v0, 0x42000000
    iget v1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->dp:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
  :L1
  .line 34
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getSuggestedMinimumWidth()I
    move-result v1
    invoke-static { v1, p1 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getDefaultSize(II)I
    move-result v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getPaddingTop()I
    move-result v2
    add-int/2addr v0, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->getPaddingBottom()I
    move-result v2
    add-int/2addr v0, v2
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->setMeasuredDimension(II)V
  :L2
  .line 35
    monitor-exit p0
    return-void
  :L3
  .line 33
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
  :L4
    move-result v0
    goto :L1
  :L5
  .line 32
    move-exception v0
    monitor-exit p0
    throw v0
.end method

.method public setL51(Z)V
  .registers 4
  .prologue
  .line 17
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->l51:Z
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->track:Landroid/graphics/Paint;
    const v1, 1308622847
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 19
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VpSeek;->prog:Landroid/graphics/Paint;
    const v1, -8336444
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 20
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/volume/VpSeek;->invalidate()V
  .line 21
    return-void
.end method
