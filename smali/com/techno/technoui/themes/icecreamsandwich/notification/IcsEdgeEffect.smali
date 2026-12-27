.class public Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;
.super Ljava/lang/Object;
.source "IcsEdgeEffect.java"

.field private final static EPSILON:F = 0.001F

.field private final static HELD_EDGE_ALPHA:F = 0.7F

.field private final static HELD_EDGE_SCALE_Y:F = 0.5F

.field private final static HELD_GLOW_ALPHA:F = 0.5F

.field private final static HELD_GLOW_SCALE_Y:F = 0.5F

.field private final static MAX_ALPHA:F = 0.8F

.field private final static MAX_GLOW_HEIGHT:F = 4.0F

.field private final static MIN_VELOCITY:I = 100

.field private final static PULL_DECAY_TIME:I = 1000

.field private final static PULL_DISTANCE_ALPHA_GLOW_FACTOR:F = 1.1F

.field private final static PULL_DISTANCE_EDGE_FACTOR:I = 7

.field private final static PULL_DISTANCE_GLOW_FACTOR:I = 7

.field private final static PULL_EDGE_BEGIN:F = 0.6F

.field private final static PULL_GLOW_BEGIN:F = 1.0F

.field private final static PULL_TIME:I = 167

.field private final static RECEDE_TIME:I = 1000

.field private final static STATE_ABSORB:I = 2

.field private final static STATE_IDLE:I = 0

.field private final static STATE_PULL:I = 1

.field private final static STATE_PULL_DECAY:I = 4

.field private final static STATE_RECEDE:I = 3

.field private final static TAG:Ljava/lang/String; = "EdgeEffect"

.field private final static VELOCITY_EDGE_FACTOR:I = 8

.field private final static VELOCITY_GLOW_FACTOR:I = 16

.field private final MIN_WIDTH:I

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

.field private final mMinWidth:I

.field private mPullDistance:F

.field private mStartTime:J

.field private mState:I

.field private mWidth:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 6
  .prologue
  .line 126
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 78
    const/16 v0, 300
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->MIN_WIDTH:I
  .line 118
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 127
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 128
    const-string v1, "jb_overscroll_edge"
    const-string v2, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
  .line 129
    const-string v1, "jb_overscroll_glow"
    const-string v2, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
  .line 131
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    const/high16 v1, 0x43960000
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mMinWidth:I
  .line 132
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 133
    return-void
.end method

.method private update()V
  .registers 10
  .prologue
    const/4 v8, 3
    const/high16 v7, 0x447a0000
    const/high16 v6, 0x3f800000
    const/4 v5, 0
  .line 340
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 341
    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
    sub-long/2addr v0, v2
    long-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
    div-float/2addr v0, v1
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 343
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v1, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v1
  .line 345
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
  .line 346
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
  .line 347
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
  .line 348
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
  .line 350
    const v2, 1065336439
    cmpl-float v0, v0, v2
    if-ltz v0, :L0
  .line 351
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    packed-switch v0, :L7
  :L0
  .line 400
    return-void
  :L1
  .line 353
    iput v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 354
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
  .line 355
    iput v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
  .line 357
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
  .line 358
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
  .line 359
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
  .line 360
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
  .line 363
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaFinish:F
  .line 364
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
  .line 365
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaFinish:F
  .line 366
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    goto :L0
  :L2
  .line 369
    const/4 v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 370
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
  .line 371
    iput v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
  .line 373
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
  .line 374
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
  .line 375
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
  .line 376
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
  .line 379
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaFinish:F
  .line 380
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
  .line 381
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaFinish:F
  .line 382
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    goto :L0
  :L3
  .line 387
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    cmpl-float v0, v0, v5
    if-eqz v0, :L5
  .line 388
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    mul-float/2addr v0, v2
    div-float v0, v6, v0
  :L4
  .line 390
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v1, v3
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
  .line 393
    iput v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    goto :L0
  :L5
  .line 389
    const v0, 2139095039
    goto :L4
  :L6
  .line 396
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    goto :L0
  .line 351
  :L7
  .packed-switch 1
    :L2
    :L1
    :L6
    :L3
  .end packed-switch
.end method

.method public draw(Landroid/graphics/Canvas;)Z
  .registers 11
  .prologue
    const/high16 v8, 0x437f0000
    const/high16 v7, 0x3f800000
    const/4 v6, 0
    const/4 v0, 0
  .line 300
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->update()V
  .line 302
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
  .line 303
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
  .line 304
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 305
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
  .line 307
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
    invoke-static { v5, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v5
    invoke-static { v6, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v5
    mul-float/2addr v5, v8
    float-to-int v5, v5
    invoke-virtual { v4, v5 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 309
    int-to-float v4, v2
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
    mul-float/2addr v4, v5
    int-to-float v5, v2
    mul-float/2addr v4, v5
    int-to-float v3, v3
    div-float v3, v4, v3
    const v4, 1058642330
    mul-float/2addr v3, v4
    int-to-float v2, v2
    const/high16 v4, 0x40800000
    mul-float/2addr v2, v4
    invoke-static { v3, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    float-to-int v2, v2
  .line 312
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mMinWidth:I
    if-ge v3, v4, :L3
  .line 314
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mMinWidth:I
    sub-int/2addr v3, v4
    div-int/lit8 v3, v3, 2
  .line 315
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    sub-int/2addr v5, v3
    invoke-virtual { v4, v3, v0, v5, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 321
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 323
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
    invoke-static { v3, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v6, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    mul-float/2addr v3, v8
    float-to-int v3, v3
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 325
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 326
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mMinWidth:I
    if-ge v2, v3, :L4
  .line 328
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mMinWidth:I
    sub-int/2addr v2, v3
    div-int/lit8 v2, v2, 2
  .line 329
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    sub-int/2addr v4, v2
    invoke-virtual { v3, v2, v0, v4, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L1
  .line 334
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 336
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
    return v0
  :L3
  .line 318
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    invoke-virtual { v3, v0, v0, v4, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L0
  :L4
  .line 332
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
    invoke-virtual { v2, v0, v0, v3, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L1
.end method

.method public finish()V
  .registers 2
  .prologue
  .line 162
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 163
    return-void
.end method

.method public isFinished()Z
  .registers 2
  .prologue
  .line 154
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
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
  .line 256
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 257
    const/16 v0, 100
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 259
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
  .line 260
    const v1, 1036831949
    int-to-float v2, v0
    const v3, 1022739087
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
  .line 264
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
  .line 265
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
  .line 268
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
  .line 269
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
  .line 273
    const/4 v1, 0
    mul-int/lit8 v2, v0, 8
    const/4 v3, 1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaFinish:F
  .line 275
    mul-int/lit8 v1, v0, 8
    int-to-float v1, v1
    const/high16 v2, 0x3f800000
  .line 276
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 275
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
  .line 282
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
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
  .line 284
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
    mul-int/lit8 v0, v0, 16
    int-to-float v0, v0
    const v2, 925353388
    mul-float/2addr v0, v2
    const v2, 1061997773
  .line 285
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 284
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaFinish:F
  .line 286
    return-void
.end method

.method public onPull(F)V
  .registers 11
  .prologue
    const/4 v8, 1
    const/high16 v7, 0x40e00000
    const/high16 v6, 0x3f800000
    const v5, 1061997773
    const/4 v4, 0
  .line 176
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 177
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    const/4 v3, 4
    if-ne v2, v3, :L1
    iget-wide v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
    cmpg-float v2, v2, v3
    if-gez v2, :L1
  :L0
  .line 215
    return-void
  :L1
  .line 180
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    if-eq v2, v8, :L2
  .line 181
    iput v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
  :L2
  .line 183
    iput v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 185
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
  .line 186
    const/high16 v0, 0x43270000
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
  .line 188
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mPullDistance:F
    add-float/2addr v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mPullDistance:F
  .line 189
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mPullDistance:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 191
    const v1, 1058642330
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
  .line 192
    const/high16 v1, 0x3f000000
    mul-float/2addr v0, v7
  .line 193
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 192
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
  .line 195
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
  .line 197
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    const v2, 1066192077
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
  .line 195
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
  .line 199
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 200
    cmpl-float v1, p1, v4
    if-lez v1, :L3
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mPullDistance:F
    cmpg-float v1, v1, v4
    if-gez v1, :L3
  .line 201
    neg-float v0, v0
  :L3
  .line 203
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mPullDistance:F
    cmpl-float v1, v1, v4
    if-nez v1, :L4
  .line 204
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
  :L4
  .line 208
    const/high16 v1, 0x40800000
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
    mul-float/2addr v0, v7
    add-float/2addr v0, v2
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
  .line 211
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaFinish:F
  .line 212
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
  .line 213
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaFinish:F
  .line 214
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
    goto/16 :L0
.end method

.method public onRelease()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 224
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mPullDistance:F
  .line 226
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
    const/4 v1, 4
    if-eq v0, v1, :L1
  :L0
  .line 243
    return-void
  :L1
  .line 230
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mState:I
  .line 231
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaStart:F
  .line 232
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYStart:F
  .line 233
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaStart:F
  .line 234
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYStart:F
  .line 236
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeAlphaFinish:F
  .line 237
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mEdgeScaleYFinish:F
  .line 238
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowAlphaFinish:F
  .line 239
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mGlowScaleYFinish:F
  .line 241
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mStartTime:J
  .line 242
    const/high16 v0, 0x447a0000
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mDuration:F
    goto :L0
.end method

.method public setSize(II)V
  .registers 3
  .prologue
  .line 142
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mWidth:I
  .line 143
    iput p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsEdgeEffect;->mHeight:I
  .line 144
    return-void
.end method
