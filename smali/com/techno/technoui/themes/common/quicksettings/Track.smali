.class public final Lcom/techno/technoui/themes/common/quicksettings/Track;
.super Landroid/graphics/drawable/Drawable;
.source "Track.java"


# instance fields
.field final bg:Landroid/graphics/Paint;

.field final fg:Landroid/graphics/Paint;

.field final h:F


# direct methods
.method public constructor <init>(F)V
    .locals 2

    .prologue
    .line 16
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 12
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->bg:Landroid/graphics/Paint;

    .line 13
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->fg:Landroid/graphics/Paint;

    .line 17
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->h:F

    .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->bg:Landroid/graphics/Paint;

    const v1, 0x4dffffff    # 5.3687088E8f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 19
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->fg:Landroid/graphics/Paint;

    const v1, -0x7f343c

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 20
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    .line 24
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/quicksettings/Track;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    .line 25
    invoke-virtual {v6}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v7

    .line 26
    iget v0, v6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->h:F

    div-float/2addr v0, v8

    sub-float v2, v7, v0

    iget v0, v6, Landroid/graphics/Rect;->right:I

    int-to-float v3, v0

    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->h:F

    div-float/2addr v0, v8

    add-float v4, v7, v0

    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->bg:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 27
    iget v0, v6, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/quicksettings/Track;->getLevel()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x461c4000    # 10000.0f

    div-float/2addr v2, v3

    mul-float/2addr v1, v2

    add-float v3, v0, v1

    .line 28
    iget v0, v6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->h:F

    div-float/2addr v0, v8

    sub-float v2, v7, v0

    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->h:F

    div-float/2addr v0, v8

    add-float v4, v7, v0

    iget-object v5, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->fg:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 29
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .prologue
    .line 39
    iget v0, p0, Lcom/techno/technoui/themes/common/quicksettings/Track;->h:F

    float-to-int v0, v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 52
    const/4 v0, -0x3

    return v0
.end method

.method protected onLevelChange(I)Z
    .locals 1

    .prologue
    .line 33
    invoke-virtual {p0}, Lcom/techno/technoui/themes/common/quicksettings/Track;->invalidateSelf()V

    .line 34
    const/4 v0, 0x1

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .prologue
    .line 44
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .prologue
    .line 48
    return-void
.end method
