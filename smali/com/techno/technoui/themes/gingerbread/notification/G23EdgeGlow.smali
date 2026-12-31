.class public Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;
.super Ljava/lang/Object;
.source "G23EdgeGlow.java"

.field private final static EPSILON:F = 0.001F

.field private final static HELD_EDGE_ALPHA:F = 0.7F

.field private final static HELD_EDGE_SCALE_Y:F = 0.5F

.field private final static HELD_GLOW_ALPHA:F = 0.5F

.field private final static HELD_GLOW_SCALE_Y:F = 0.5F

.field private final static MAX_ALPHA:F = 0.8F

.field private final static MAX_GLOW_HEIGHT:F = 3.0F

.field private final static MIN_VELOCITY:I = 100

.field private final static PULL_DECAY_TIME:I = 1000

.field private final static PULL_DISTANCE_ALPHA_GLOW_FACTOR:F = 0.8F

.field private final static PULL_DISTANCE_EDGE_FACTOR:I = 5

.field private final static PULL_DISTANCE_GLOW_FACTOR:I = 5

.field private final static PULL_EDGE_BEGIN:F = 0.6F

.field private final static PULL_GLOW_BEGIN:F = 1.0F

.field private final static PULL_TIME:I = 167

.field private final static RECEDE_TIME:I = 1000

.field private final static STATE_ABSORB:I = 2

.field private final static STATE_IDLE:I = 0

.field private final static STATE_PULL:I = 1

.field private final static STATE_PULL_DECAY:I = 4

.field private final static STATE_RECEDE:I = 3

.field private final static TAG:Ljava/lang/String; = "G23EdgeGlow"

.field private final static VELOCITY_EDGE_FACTOR:I = 8

.field private final static VELOCITY_GLOW_FACTOR:I = 16

.field private mDuration:F

.field private final mEdge:Landroid/graphics/drawable/Drawable;

.field private mEdgeAlpha:F

.field private mEdgeAlphaFinish:F

.field private mEdgeAlphaStart:F

.field private mEdgeScaleY:F

.field private mEdgeScaleYFinish:F

.field private mEdgeScaleYStart:F

.field private final mGlow:Landroid/graphics/drawable/Drawable;

.field private mGlowAlpha:F

.field private mGlowAlphaFinish:F

.field private mGlowAlphaStart:F

.field private mGlowScaleY:F

.field private mGlowScaleYFinish:F

.field private mGlowScaleYStart:F

.field private mHeight:I

.field private final mInterpolator:Landroid/view/animation/Interpolator;

.field private mPullDistance:F

.field private mStartTime:J

.field private mState:I

.field private mWidth:I

.method public constructor <init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .prologue
  .line 103
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 99
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 104
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdge:Landroid/graphics/drawable/Drawable;
  .line 105
    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlow:Landroid/graphics/drawable/Drawable;
  .line 107
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 108
    return-void
.end method

.method private update()V
  .registers 9
  .prologue
    const/high16 v7, 0x447a0000
    const/high16 v6, 0x3f800000
    const/4 v5, 0
  .line 267
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 268
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
    sub-long/2addr v0, v2
    long-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
    div-float/2addr v0, v1
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 270
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v1, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v1
  .line 272
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
  .line 273
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
  .line 274
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
  .line 275
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
  .line 277
    const v2, 1065336439
    cmpl-float v0, v0, v2
    if-ltz v0, :L0
  .line 278
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    packed-switch v0, :L7
  :L0
  .line 326
    return-void
  :L1
  .line 280
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 281
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
  .line 282
    iput v7, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
  .line 284
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
  .line 285
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
  .line 286
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
  .line 287
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
  .line 290
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaFinish:F
  .line 291
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
  .line 292
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaFinish:F
  .line 293
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    goto :L0
  :L2
  .line 296
    const/4 v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 297
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
  .line 298
    iput v7, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
  .line 300
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
  .line 301
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
  .line 302
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
  .line 303
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
  .line 306
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaFinish:F
  .line 307
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
  .line 308
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaFinish:F
  .line 309
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    goto :L0
  :L3
  .line 314
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    cmpl-float v0, v0, v5
    if-eqz v0, :L5
  .line 315
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    mul-float/2addr v0, v2
    div-float v0, v6, v0
  :L4
  .line 317
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v1, v3
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
    goto :L0
  :L5
  .line 316
    const v0, 2139095039
    goto :L4
  :L6
  .line 322
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    goto :L0
  .line 278
  :L7
  .packed-switch 1
    :L2
    :L1
    :L6
    :L3
  .end packed-switch
.end method

.method public draw(Landroid/graphics/Canvas;)Z
  .registers 13
  .prologue
    const/high16 v10, 0x437f0000
    const/high16 v9, 0x3f800000
    const/4 v8, 0
    const/4 v0, 0
  .line 245
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->update()V
  .line 247
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
  .line 248
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 250
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mHeight:I
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mWidth:I
    int-to-float v4, v4
    div-float/2addr v3, v4
  .line 252
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
    invoke-static { v5, v9 }, Ljava/lang/Math;->min(FF)F
    move-result v5
    invoke-static { v8, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v5
    mul-float/2addr v5, v10
    float-to-int v5, v5
    invoke-virtual { v4, v5 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 255
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mWidth:I
    neg-int v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mWidth:I
    mul-int/lit8 v6, v6, 2
    int-to-float v2, v2
    iget v7, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
    mul-float/2addr v2, v7
    mul-float/2addr v2, v3
    const v3, 1058642330
    mul-float/2addr v2, v3
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mHeight:I
    int-to-float v3, v3
    const/high16 v7, 0x40400000
    mul-float/2addr v3, v7
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { v4, v5, v0, v6, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 257
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 259
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
    invoke-static { v3, v9 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v8, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    mul-float/2addr v3, v10
    float-to-int v3, v3
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 260
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mWidth:I
    int-to-float v1, v1
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
    mul-float/2addr v1, v4
    float-to-int v1, v1
    invoke-virtual { v2, v0, v0, v3, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 261
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 263
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    if-eqz v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method public finish()V
  .registers 2
  .prologue
  .line 120
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 121
    return-void
.end method

.method public isFinished()Z
  .registers 2
  .prologue
  .line 116
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onAbsorb(I)V
  .registers 8
  .prologue
    const/high16 v5, 0x3f000000
    const/4 v4, 0
  .line 201
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 202
    const/16 v0, 100
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 204
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
  .line 205
    const v1, 1036831949
    int-to-float v2, v0
    const v3, 1022739087
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
  .line 209
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
  .line 210
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
  .line 213
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
  .line 214
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
  .line 218
    const/4 v1, 0
    mul-int/lit8 v2, v0, 8
    const/4 v3, 1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaFinish:F
  .line 220
    mul-int/lit8 v1, v0, 8
    int-to-float v1, v1
    const/high16 v2, 0x3f800000
  .line 221
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 220
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
  .line 227
    const v1, 1020054733
    div-int/lit8 v2, v0, 100
    mul-int/2addr v2, v0
    int-to-float v2, v2
    const v3, 958220626
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    const/high16 v2, 0x3fe00000
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
  .line 229
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
    mul-int/lit8 v0, v0, 16
    int-to-float v0, v0
    const v2, 925353388
    mul-float/2addr v0, v2
    const v2, 1061997773
  .line 230
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 229
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaFinish:F
  .line 231
    return-void
.end method

.method public onPull(F)V
  .registers 11
  .prologue
    const/4 v8, 1
    const/high16 v7, 0x40a00000
    const/high16 v6, 0x3f800000
    const v5, 1061997773
    const/4 v4, 0
  .line 129
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 130
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    const/4 v3, 4
    if-ne v2, v3, :L1
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
    cmpg-float v2, v2, v3
    if-gez v2, :L1
  :L0
  .line 168
    return-void
  :L1
  .line 133
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    if-eq v2, v8, :L2
  .line 134
    iput v6, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
  :L2
  .line 136
    iput v8, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 138
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
  .line 139
    const/high16 v0, 0x43270000
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
  .line 141
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mPullDistance:F
    add-float/2addr v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mPullDistance:F
  .line 142
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mPullDistance:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 144
    const v1, 1058642330
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
  .line 145
    const/high16 v1, 0x3f000000
    mul-float/2addr v0, v7
  .line 146
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 145
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
  .line 148
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
  .line 150
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    mul-float/2addr v1, v5
    add-float/2addr v0, v1
  .line 148
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
  .line 152
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 153
    cmpl-float v1, p1, v4
    if-lez v1, :L3
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mPullDistance:F
    cmpg-float v1, v1, v4
    if-gez v1, :L3
  .line 154
    neg-float v0, v0
  :L3
  .line 156
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mPullDistance:F
    cmpl-float v1, v1, v4
    if-nez v1, :L4
  .line 157
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
  :L4
  .line 161
    const/high16 v1, 0x40400000
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
    mul-float/2addr v0, v7
    add-float/2addr v0, v2
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
  .line 164
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaFinish:F
  .line 165
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
  .line 166
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaFinish:F
  .line 167
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
    goto/16 :L0
.end method

.method public onRelease()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 174
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mPullDistance:F
  .line 176
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
    const/4 v1, 4
    if-eq v0, v1, :L1
  :L0
  .line 193
    return-void
  :L1
  .line 180
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mState:I
  .line 181
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaStart:F
  .line 182
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYStart:F
  .line 183
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaStart:F
  .line 184
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYStart:F
  .line 186
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeAlphaFinish:F
  .line 187
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mEdgeScaleYFinish:F
  .line 188
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowAlphaFinish:F
  .line 189
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mGlowScaleYFinish:F
  .line 191
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mStartTime:J
  .line 192
    const/high16 v0, 0x447a0000
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mDuration:F
    goto :L0
.end method

.method public setSize(II)V
  .registers 3
  .prologue
  .line 111
    iput p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mWidth:I
  .line 112
    iput p2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23EdgeGlow;->mHeight:I
  .line 113
    return-void
.end method
