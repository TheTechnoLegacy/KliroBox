.class public Lcom/techno/technoui/themes/common/glowpad/PointCloud;
.super Ljava/lang/Object;
.source "PointCloud.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;,
    Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;,
    Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;
  }
.end annotation

.field private final static INNER_POINTS:I = 8

.field private final static MAX_POINT_SIZE:F = 4.0F

.field private final static MIN_POINT_SIZE:F = 2.0F

.field private final static PI:F = 3.1415927F

.field private final static TAG:Ljava/lang/String; = "PointCloud"

.field public glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;

.field private mCenterX:F

.field private mCenterY:F

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mOuterRadius:F

.field private mPaint:Landroid/graphics/Paint;

.field private mPointCloud:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;",
      ">;"
    }
  .end annotation
.end field

.field private mScale:F

.field public waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;

.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
  .registers 6
  .prologue
    const/4 v3, 0
    const/16 v1, 255
    const/4 v2, 1
  .line 117
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPointCloud:Ljava/util/ArrayList;
  .line 37
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mScale:F
  .line 41
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;-><init>(Lcom/techno/technoui/themes/common/glowpad/PointCloud;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
  .line 42
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;-><init>(Lcom/techno/technoui/themes/common/glowpad/PointCloud;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
  .line 118
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
  .line 119
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
    invoke-static { v1, v1, v1 }, Landroid/graphics/Color;->rgb(III)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 124
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 126
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    invoke-virtual { p1, v3, v3, v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 128
    return-void
.end method

.method private static hypot(FF)F
  .registers 4
  .prologue
  .line 170
    mul-float v0, p0, p0
    mul-float v1, p1, p1
    add-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method private interp(FFF)F
  .registers 5
  .prologue
  .line 199
    sub-float v0, p2, p1
    mul-float/2addr v0, p3
    add-float/2addr v0, p1
    return v0
.end method

.method private static max(FF)F
  .registers 3
  .prologue
  .line 174
    cmpl-float v0, p0, p1
    if-lez v0, :L1
  :L0
    return p0
  :L1
    move p0, p1
    goto :L0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 13
  .prologue
    const/4 v10, 1
    const/high16 v9, 0x40800000
    const/high16 v8, 0x3f000000
  .line 203
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPointCloud:Ljava/util/ArrayList;
  .line 204
    invoke-virtual { p1, v10 }, Landroid/graphics/Canvas;->save(I)I
  .line 205
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mScale:F
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mScale:F
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mCenterX:F
    iget v4, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mCenterY:F
    invoke-virtual { p1, v0, v1, v3, v4 }, Landroid/graphics/Canvas;->scale(FFFF)V
  .line 206
    const/4 v0, 0
    move v1, v0
  :L0
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L4
  .line 207
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;
  .line 208
    const/high16 v3, 0x40000000
    iget v4, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->radius:F
    iget v5, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mOuterRadius:F
    div-float/2addr v4, v5
    invoke-direct { p0, v9, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->interp(FFF)F
    move-result v3
  .line 210
    iget v4, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->x:F
    iget v5, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mCenterX:F
    add-float/2addr v4, v5
  .line 211
    iget v5, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->y:F
    iget v6, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mCenterY:F
    add-float/2addr v5, v6
  .line 212
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->getAlphaForPoint(Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;)I
    move-result v0
  .line 214
    if-nez v0, :L2
  :L1
  .line 206
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 216
    iget-object v6, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v6, :L3
  .line 217
    invoke-virtual { p1, v10 }, Landroid/graphics/Canvas;->save(I)I
  .line 218
    iget-object v6, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v6 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v6
    int-to-float v6, v6
    mul-float/2addr v6, v8
  .line 219
    iget-object v7, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v7 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v7
    int-to-float v7, v7
    mul-float/2addr v7, v8
  .line 220
    div-float/2addr v3, v9
  .line 221
    invoke-virtual { p1, v3, v3, v4, v5 }, Landroid/graphics/Canvas;->scale(FFFF)V
  .line 222
    sub-float v3, v4, v6
    sub-float v4, v5, v7
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 223
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 224
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 225
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    goto :L1
  :L3
  .line 227
    iget-object v6, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v6, v0 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v4, v5, v3, v0 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    goto :L1
  :L4
  .line 231
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 232
    return-void
.end method

.method public getAlphaForPoint(Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;)I
  .registers 11
  .prologue
    const v8, 1061752795
    const/4 v1, 0
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->access$000(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
    move-result v0
    iget v2, p1, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->x:F
    sub-float/2addr v0, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->access$100(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
    move-result v2
    iget v3, p1, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->y:F
    sub-float/2addr v2, v3
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->hypot(FF)F
    move-result v0
  .line 181
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->access$200(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
    move-result v2
    cmpg-float v2, v0, v2
    if-gez v2, :L2
  .line 182
    mul-float/2addr v0, v8
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->access$200(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
    move-result v2
    div-float/2addr v0, v2
    float-to-double v2, v0
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    double-to-float v0, v2
  .line 183
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->access$300(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
    move-result v2
    float-to-double v4, v0
    const-wide v6, 4621819117588971520L
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    double-to-float v0, v4
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->max(FF)F
    move-result v0
    mul-float/2addr v0, v2
  :L0
  .line 187
    iget v2, p1, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->x:F
    iget v3, p1, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->y:F
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->hypot(FF)F
    move-result v2
  .line 188
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->access$400(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
    move-result v3
    sub-float/2addr v2, v3
  .line 190
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->access$500(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
    move-result v3
    const/high16 v4, 0x3f000000
    mul-float/2addr v3, v4
    cmpg-float v3, v2, v3
    if-gez v3, :L1
    cmpg-float v3, v2, v1
    if-gez v3, :L1
  .line 191
    mul-float/2addr v2, v8
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->access$500(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
    move-result v3
    div-float/2addr v2, v3
    float-to-double v2, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    double-to-float v2, v2
  .line 192
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->access$600(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
    move-result v3
    float-to-double v4, v2
    const-wide v6, 4626322717216342016L
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    double-to-float v2, v4
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->max(FF)F
    move-result v1
    mul-float/2addr v1, v3
  :L1
  .line 195
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->max(FF)F
    move-result v0
    const/high16 v1, 0x437f0000
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
  :L2
    move v0, v1
    goto :L0
.end method

.method public getScale()F
  .registers 2
  .prologue
  .line 166
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mScale:F
    return v0
.end method

.method public makePointCloud(FF)V
  .registers 15
  .prologue
  .line 136
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-nez v0, :L1
  .line 137
    const-string v0, "PointCloud"
    const-string v1, "Must specify an inner radius"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 159
    return-void
  :L1
  .line 140
    iput p2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mOuterRadius:F
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPointCloud:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 142
    sub-float v0, p2, p1
  .line 143
    const v1, 1086918619
    mul-float/2addr v1, p1
    const/high16 v2, 0x41000000
    div-float v3, v1, v2
  .line 144
    div-float v1, v0, v3
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v4
  .line 145
    int-to-float v1, v4
    div-float v5, v0, v1
  .line 147
    const/4 v0, 0
    move v2, v0
  :L2
    if-gt v2, v4, :L0
  .line 148
    const v0, 1086918619
    mul-float/2addr v0, p1
  .line 149
    div-float/2addr v0, v3
    float-to-int v6, v0
  .line 150
    const v1, 1070141403
  .line 151
    const v0, 1086918619
    int-to-float v7, v6
    div-float v7, v0, v7
  .line 152
    const/4 v0, 0
  :L3
    if-ge v0, v6, :L4
  .line 153
    float-to-double v8, v1
    invoke-static { v8, v9 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v8
    double-to-float v8, v8
    mul-float/2addr v8, p1
  .line 154
    float-to-double v10, v1
    invoke-static { v10, v11 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v10
    double-to-float v9, v10
    mul-float/2addr v9, p1
  .line 155
    add-float/2addr v1, v7
  .line 156
    iget-object v10, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mPointCloud:Ljava/util/ArrayList;
    new-instance v11, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;
    invoke-direct { v11, p0, v8, v9, p1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;-><init>(Lcom/techno/technoui/themes/common/glowpad/PointCloud;FFF)V
    invoke-virtual { v10, v11 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 152
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 147
    add-int/lit8 v0, v2, 1
    add-float/2addr p1, v5
    move v2, v0
    goto :L2
.end method

.method public setCenter(FF)V
  .registers 3
  .prologue
  .line 131
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mCenterX:F
  .line 132
    iput p2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mCenterY:F
  .line 133
    return-void
.end method

.method public setScale(F)V
  .registers 2
  .prologue
  .line 162
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->mScale:F
  .line 163
    return-void
.end method
