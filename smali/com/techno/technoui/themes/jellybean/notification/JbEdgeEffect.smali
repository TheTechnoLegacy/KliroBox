.class public Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;
.super Ljava/lang/Object;
.source "JbEdgeEffect.java"

.field private final static EPSILON:F = 0.001F

.field private final static HELD_EDGE_SCALE_Y:F = 0.5F

.field private final static MAX_ALPHA:F = 1.0F

.field private final static MAX_GLOW_HEIGHT:F = 4.0F

.field private final static MIN_VELOCITY:I = 100

.field private final static MIN_WIDTH:I = 300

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

.field private final mBounds:Landroid/graphics/Rect;

.field private mDuration:F

.field private final mEdge:Landroid/graphics/drawable/Drawable;

.field private mEdgeAlpha:F

.field private mEdgeAlphaFinish:F

.field private mEdgeAlphaStart:F

.field private final mEdgeHeight:I

.field private mEdgeScaleY:F

.field private mEdgeScaleYFinish:F

.field private mEdgeScaleYStart:F

.field private final mGlow:Landroid/graphics/drawable/Drawable;

.field private mGlowAlpha:F

.field private mGlowAlphaFinish:F

.field private mGlowAlphaStart:F

.field private final mGlowHeight:I

.field private mGlowScaleY:F

.field private mGlowScaleYFinish:F

.field private mGlowScaleYStart:F

.field private final mGlowWidth:I

.field private mHeight:I

.field private final mInterpolator:Landroid/view/animation/Interpolator;

.field private final mMaxEffectHeight:I

.field private final mMinWidth:I

.field private mPullDistance:F

.field private mStartTime:J

.field private mState:I

.field private mWidth:I

.field private mX:I

.field private mY:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 8
  .prologue
    const/high16 v5, 0x40800000
    const/high16 v4, 0x3f000000
  .line 134
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 119
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 123
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mBounds:Landroid/graphics/Rect;
  .line 135
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 136
    const-string v1, "jb_overscroll_edge"
    const-string v2, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
  .line 137
    const-string v1, "jb_overscroll_glow"
    const-string v2, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
  .line 139
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeHeight:I
  .line 140
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowWidth:I
  .line 143
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
    int-to-float v1, v1
    mul-float/2addr v1, v5
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowWidth:I
    int-to-float v2, v2
    div-float/2addr v1, v2
    const v2, 1058642330
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    mul-float/2addr v2, v5
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    add-float/2addr v1, v4
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMaxEffectHeight:I
  .line 147
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    const/high16 v1, 0x43960000
    mul-float/2addr v0, v1
    add-float/2addr v0, v4
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMinWidth:I
  .line 148
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 149
    return-void
.end method

.method private update()V
  .registers 10
  .prologue
    const/4 v8, 3
    const/high16 v7, 0x447a0000
    const/high16 v6, 0x3f800000
    const/4 v5, 0
  .line 379
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 380
    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
    sub-long/2addr v0, v2
    long-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
    div-float/2addr v0, v1
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 382
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v1, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v1
  .line 384
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
  .line 385
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
  .line 386
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
  .line 387
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
  .line 389
    const v2, 1065336439
    cmpl-float v0, v0, v2
    if-ltz v0, :L0
  .line 390
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    packed-switch v0, :L7
  :L0
  .line 439
    return-void
  :L1
  .line 392
    iput v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 393
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
  .line 394
    iput v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
  .line 396
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
  .line 397
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
  .line 398
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
  .line 399
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
  .line 402
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaFinish:F
  .line 403
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
  .line 404
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaFinish:F
  .line 405
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    goto :L0
  :L2
  .line 408
    const/4 v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 409
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
  .line 410
    iput v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
  .line 412
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
  .line 413
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
  .line 414
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
  .line 415
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
  .line 418
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaFinish:F
  .line 419
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
  .line 420
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaFinish:F
  .line 421
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    goto :L0
  :L3
  .line 426
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    cmpl-float v0, v0, v5
    if-eqz v0, :L5
  .line 427
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    mul-float/2addr v0, v2
    div-float v0, v6, v0
  :L4
  .line 429
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v1, v3
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
  .line 432
    iput v8, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    goto :L0
  :L5
  .line 428
    const v0, 2139095039
    goto :L4
  :L6
  .line 435
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    goto :L0
  .line 390
  :L7
  .packed-switch 1
    :L2
    :L1
    :L6
    :L3
  .end packed-switch
.end method

.method public draw(Landroid/graphics/Canvas;)Z
  .registers 10
  .prologue
    const/high16 v7, 0x437f0000
    const/high16 v6, 0x3f800000
    const/4 v5, 0
    const/4 v0, 0
  .line 328
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->update()V
  .line 330
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
    invoke-static { v2, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    mul-float/2addr v2, v7
    float-to-int v2, v2
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 332
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowWidth:I
    int-to-float v2, v2
    div-float/2addr v1, v2
    const v2, 1058642330
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    const/high16 v3, 0x40800000
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    float-to-int v1, v1
  .line 335
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMinWidth:I
    if-ge v2, v3, :L4
  .line 337
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMinWidth:I
    sub-int/2addr v2, v3
    div-int/lit8 v2, v2, 2
  .line 338
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    sub-int/2addr v4, v2
    invoke-virtual { v3, v2, v0, v4, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 344
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 346
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
    invoke-static { v3, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v5, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    mul-float/2addr v3, v7
    float-to-int v3, v3
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 348
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeHeight:I
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
    mul-float/2addr v2, v3
    float-to-int v2, v2
  .line 349
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMinWidth:I
    if-ge v3, v4, :L5
  .line 351
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMinWidth:I
    sub-int/2addr v3, v4
    div-int/lit8 v3, v3, 2
  .line 352
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    sub-int/2addr v5, v3
    invoke-virtual { v4, v3, v0, v5, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L1
  .line 357
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 359
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    const/4 v4, 3
    if-ne v3, v4, :L2
    if-nez v1, :L2
    if-nez v2, :L2
  .line 360
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  :L2
  .line 363
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    if-eqz v1, :L3
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 341
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    invoke-virtual { v2, v0, v0, v3, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L0
  :L5
  .line 355
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    invoke-virtual { v3, v0, v0, v4, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L1
.end method

.method public finish()V
  .registers 2
  .prologue
  .line 190
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 191
    return-void
.end method

.method public getBounds(Z)Landroid/graphics/Rect;
  .registers 6
  .prologue
    const/4 v0, 0
  .line 372
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mBounds:Landroid/graphics/Rect;
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMaxEffectHeight:I
    invoke-virtual { v1, v0, v0, v2, v3 }, Landroid/graphics/Rect;->set(IIII)V
  .line 373
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mBounds:Landroid/graphics/Rect;
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mX:I
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mY:I
    if-eqz p1, :L0
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mMaxEffectHeight:I
  :L0
    sub-int v0, v3, v0
    invoke-virtual { v1, v2, v0 }, Landroid/graphics/Rect;->offset(II)V
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mBounds:Landroid/graphics/Rect;
    return-object v0
.end method

.method public isFinished()Z
  .registers 2
  .prologue
  .line 182
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onAbsorb(I)V
  .registers 9
  .prologue
    const/high16 v6, 0x3f800000
    const/high16 v5, 0x3f000000
    const/4 v4, 0
  .line 284
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 285
    const/16 v0, 100
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 287
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
  .line 288
    const v1, 1036831949
    int-to-float v2, v0
    const v3, 1022739087
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
  .line 292
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
  .line 293
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
  .line 296
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
  .line 297
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
  .line 301
    const/4 v1, 0
    mul-int/lit8 v2, v0, 8
    const/4 v3, 1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaFinish:F
  .line 303
    mul-int/lit8 v1, v0, 8
    int-to-float v1, v1
  .line 304
    invoke-static { v1, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 303
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
  .line 310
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
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
  .line 312
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
    mul-int/lit8 v0, v0, 16
    int-to-float v0, v0
    const v2, 925353388
    mul-float/2addr v0, v2
  .line 313
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 312
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaFinish:F
  .line 314
    return-void
.end method

.method public onPull(F)V
  .registers 10
  .prologue
    const/4 v7, 1
    const/high16 v6, 0x40e00000
    const/high16 v5, 0x3f800000
    const/4 v4, 0
  .line 204
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 205
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    const/4 v3, 4
    if-ne v2, v3, :L1
    iget-wide v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
    cmpg-float v2, v2, v3
    if-gez v2, :L1
  :L0
  .line 243
    return-void
  :L1
  .line 208
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    if-eq v2, v7, :L2
  .line 209
    iput v5, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
  :L2
  .line 211
    iput v7, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 213
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
  .line 214
    const/high16 v0, 0x43270000
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
  .line 216
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mPullDistance:F
    add-float/2addr v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mPullDistance:F
  .line 217
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mPullDistance:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 219
    const v1, 1058642330
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
  .line 220
    const/high16 v1, 0x3f000000
    mul-float/2addr v0, v6
  .line 221
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 220
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
  .line 223
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
  .line 225
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    const v2, 1066192077
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
  .line 223
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
  .line 227
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 228
    cmpl-float v1, p1, v4
    if-lez v1, :L3
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mPullDistance:F
    cmpg-float v1, v1, v4
    if-gez v1, :L3
  .line 229
    neg-float v0, v0
  :L3
  .line 231
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mPullDistance:F
    cmpl-float v1, v1, v4
    if-nez v1, :L4
  .line 232
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
  :L4
  .line 236
    const/high16 v1, 0x40800000
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
    mul-float/2addr v0, v6
    add-float/2addr v0, v2
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
  .line 239
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaFinish:F
  .line 240
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
  .line 241
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaFinish:F
  .line 242
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
    goto/16 :L0
.end method

.method public onRelease()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 252
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mPullDistance:F
  .line 254
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
    const/4 v1, 4
    if-eq v0, v1, :L1
  :L0
  .line 271
    return-void
  :L1
  .line 258
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mState:I
  .line 259
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaStart:F
  .line 260
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYStart:F
  .line 261
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaStart:F
  .line 262
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYStart:F
  .line 264
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeAlphaFinish:F
  .line 265
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mEdgeScaleYFinish:F
  .line 266
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowAlphaFinish:F
  .line 267
    iput v2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mGlowScaleYFinish:F
  .line 269
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mStartTime:J
  .line 270
    const/high16 v0, 0x447a0000
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mDuration:F
    goto :L0
.end method

.method setPosition(II)V
  .registers 3
  .prologue
  .line 170
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mX:I
  .line 171
    iput p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mY:I
  .line 172
    return-void
.end method

.method public setSize(II)V
  .registers 3
  .prologue
  .line 158
    iput p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mWidth:I
  .line 159
    iput p2, p0, Lcom/techno/technoui/themes/jellybean/notification/JbEdgeEffect;->mHeight:I
  .line 160
    return-void
.end method
