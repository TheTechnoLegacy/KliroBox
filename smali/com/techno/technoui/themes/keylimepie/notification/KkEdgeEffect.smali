.class public Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;
.super Ljava/lang/Object;
.source "KkEdgeEffect.java"

.field private final static EPSILON:F = 0.001F

.field private final static HELD_EDGE_SCALE_Y:F = 0.5F

.field private final static MAX_ALPHA:F = 1.0F

.field private final static MAX_GLOW_HEIGHT:F = 4.0F

.field private final static MAX_VELOCITY:I = 10000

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

.field private final static VELOCITY_GLOW_FACTOR:I = 12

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
  .registers 10
  .prologue
    const/high16 v7, 0x40800000
    const/high16 v6, 0x3f000000
  .line 136
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 121
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 125
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mBounds:Landroid/graphics/Rect;
  .line 137
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 138
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "kk44_overscroll_edge"
    const-string v4, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
  .line 139
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const-string v3, "kk44_overscroll_glow"
    const-string v4, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v3, v4, v5 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeHeight:I
  .line 142
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
  .line 143
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowWidth:I
  .line 145
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
    int-to-float v1, v1
    mul-float/2addr v1, v7
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowWidth:I
    int-to-float v2, v2
    div-float/2addr v1, v2
    const v2, 1058642330
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    mul-float/2addr v2, v7
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    add-float/2addr v1, v6
    float-to-int v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMaxEffectHeight:I
  .line 149
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    const/high16 v1, 0x43960000
    mul-float/2addr v0, v1
    add-float/2addr v0, v6
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMinWidth:I
  .line 150
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 151
    return-void
.end method

.method private update()V
  .registers 10
  .prologue
    const/4 v8, 3
    const/high16 v7, 0x447a0000
    const/high16 v6, 0x3f800000
    const/4 v5, 0
  .line 381
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 382
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
    sub-long/2addr v0, v2
    long-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
    div-float/2addr v0, v1
    invoke-static { v0, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 384
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mInterpolator:Landroid/view/animation/Interpolator;
    invoke-interface { v1, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v1
  .line 386
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
  .line 387
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
  .line 388
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
  .line 389
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v3, v1
    add-float/2addr v2, v3
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
  .line 391
    const v2, 1065336439
    cmpl-float v0, v0, v2
    if-ltz v0, :L0
  .line 392
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    packed-switch v0, :L7
  :L0
  .line 441
    return-void
  :L1
  .line 394
    iput v8, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 395
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
  .line 396
    iput v7, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
  .line 398
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
  .line 399
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
  .line 400
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
  .line 401
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
  .line 404
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaFinish:F
  .line 405
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
  .line 406
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaFinish:F
  .line 407
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    goto :L0
  :L2
  .line 410
    const/4 v0, 4
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 411
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
  .line 412
    iput v7, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
  .line 414
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
  .line 415
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
  .line 416
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
  .line 417
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
  .line 420
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaFinish:F
  .line 421
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
  .line 422
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaFinish:F
  .line 423
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    goto :L0
  :L3
  .line 428
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    cmpl-float v0, v0, v5
    if-eqz v0, :L5
  .line 429
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    mul-float/2addr v0, v2
    div-float v0, v6, v0
  :L4
  .line 431
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
    sub-float/2addr v3, v4
    mul-float/2addr v1, v3
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
  .line 434
    iput v8, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    goto :L0
  :L5
  .line 430
    const v0, 2139095039
    goto :L4
  :L6
  .line 437
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    goto :L0
  .line 392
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
  .line 330
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->update()V
  .line 332
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
    invoke-static { v2, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    mul-float/2addr v2, v7
    float-to-int v2, v2
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 334
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowWidth:I
    int-to-float v2, v2
    div-float/2addr v1, v2
    const v2, 1058642330
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowHeight:I
    int-to-float v2, v2
    const/high16 v3, 0x40800000
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    float-to-int v1, v1
  .line 337
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMinWidth:I
    if-ge v2, v3, :L4
  .line 339
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMinWidth:I
    sub-int/2addr v2, v3
    div-int/lit8 v2, v2, 2
  .line 340
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    sub-int/2addr v4, v2
    invoke-virtual { v3, v2, v0, v4, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 346
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v2, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 348
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
    invoke-static { v3, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v5, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    mul-float/2addr v3, v7
    float-to-int v3, v3
    invoke-virtual { v2, v3 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 350
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeHeight:I
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
    mul-float/2addr v2, v3
    float-to-int v2, v2
  .line 351
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMinWidth:I
    if-ge v3, v4, :L5
  .line 353
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMinWidth:I
    sub-int/2addr v3, v4
    div-int/lit8 v3, v3, 2
  .line 354
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    sub-int/2addr v5, v3
    invoke-virtual { v4, v3, v0, v5, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L1
  .line 359
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 361
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    const/4 v4, 3
    if-ne v3, v4, :L2
    if-nez v1, :L2
    if-nez v2, :L2
  .line 362
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  :L2
  .line 365
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    if-eqz v1, :L3
    const/4 v0, 1
  :L3
    return v0
  :L4
  .line 343
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlow:Landroid/graphics/drawable/Drawable;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    invoke-virtual { v2, v0, v0, v3, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L0
  :L5
  .line 357
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdge:Landroid/graphics/drawable/Drawable;
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    invoke-virtual { v3, v0, v0, v4, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L1
.end method

.method public finish()V
  .registers 2
  .prologue
  .line 192
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 193
    return-void
.end method

.method public getBounds(Z)Landroid/graphics/Rect;
  .registers 6
  .prologue
    const/4 v0, 0
  .line 374
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mBounds:Landroid/graphics/Rect;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMaxEffectHeight:I
    invoke-virtual { v1, v0, v0, v2, v3 }, Landroid/graphics/Rect;->set(IIII)V
  .line 375
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mBounds:Landroid/graphics/Rect;
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mX:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mY:I
    if-eqz p1, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mMaxEffectHeight:I
  :L0
    sub-int v0, v3, v0
    invoke-virtual { v1, v2, v0 }, Landroid/graphics/Rect;->offset(II)V
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mBounds:Landroid/graphics/Rect;
    return-object v0
.end method

.method public isFinished()Z
  .registers 2
  .prologue
  .line 184
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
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
    const/high16 v5, 0x3f800000
    const/4 v4, 0
  .line 286
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 287
    const/16 v0, 100
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    const/16 v1, 10000
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 289
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
  .line 290
    const v1, 1041865114
    int-to-float v2, v0
    const v3, 1017370378
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
  .line 294
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
  .line 295
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
  .line 298
    const v1, 1050253722
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
  .line 299
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
  .line 303
    const/4 v1, 0
    mul-int/lit8 v2, v0, 8
    const/4 v3, 1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaFinish:F
  .line 305
    const/high16 v1, 0x3f000000
    mul-int/lit8 v2, v0, 8
    int-to-float v2, v2
  .line 306
    invoke-static { v2, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
  .line 305
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
  .line 312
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
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
  .line 314
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
    mul-int/lit8 v0, v0, 12
    int-to-float v0, v0
    const v2, 925353388
    mul-float/2addr v0, v2
  .line 315
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 314
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaFinish:F
  .line 316
    return-void
.end method

.method public onPull(F)V
  .registers 10
  .prologue
    const/4 v7, 1
    const/high16 v6, 0x40e00000
    const/high16 v5, 0x3f800000
    const/4 v4, 0
  .line 206
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 207
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    const/4 v3, 4
    if-ne v2, v3, :L1
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
    cmpg-float v2, v2, v3
    if-gez v2, :L1
  :L0
  .line 245
    return-void
  :L1
  .line 210
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    if-eq v2, v7, :L2
  .line 211
    iput v5, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
  :L2
  .line 213
    iput v7, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 215
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
  .line 216
    const/high16 v0, 0x43270000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
  .line 218
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mPullDistance:F
    add-float/2addr v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mPullDistance:F
  .line 219
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mPullDistance:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 221
    const v1, 1058642330
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
  .line 222
    const/high16 v1, 0x3f000000
    mul-float/2addr v0, v6
  .line 223
    invoke-static { v0, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 222
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
  .line 225
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
  .line 227
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    const v2, 1066192077
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
  .line 225
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
  .line 229
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 230
    cmpl-float v1, p1, v4
    if-lez v1, :L3
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mPullDistance:F
    cmpg-float v1, v1, v4
    if-gez v1, :L3
  .line 231
    neg-float v0, v0
  :L3
  .line 233
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mPullDistance:F
    cmpl-float v1, v1, v4
    if-nez v1, :L4
  .line 234
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
  :L4
  .line 238
    const/high16 v1, 0x40800000
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
    mul-float/2addr v0, v6
    add-float/2addr v0, v2
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
  .line 241
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaFinish:F
  .line 242
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
  .line 243
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaFinish:F
  .line 244
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
    goto/16 :L0
.end method

.method public onRelease()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 254
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mPullDistance:F
  .line 256
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
    const/4 v1, 4
    if-eq v0, v1, :L1
  :L0
  .line 273
    return-void
  :L1
  .line 260
    const/4 v0, 3
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mState:I
  .line 261
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaStart:F
  .line 262
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYStart:F
  .line 263
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlpha:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaStart:F
  .line 264
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleY:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYStart:F
  .line 266
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeAlphaFinish:F
  .line 267
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mEdgeScaleYFinish:F
  .line 268
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowAlphaFinish:F
  .line 269
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mGlowScaleYFinish:F
  .line 271
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mStartTime:J
  .line 272
    const/high16 v0, 0x447a0000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mDuration:F
    goto :L0
.end method

.method setPosition(II)V
  .registers 3
  .prologue
  .line 172
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mX:I
  .line 173
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mY:I
  .line 174
    return-void
.end method

.method public setSize(II)V
  .registers 3
  .prologue
  .line 160
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mWidth:I
  .line 161
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkEdgeEffect;->mHeight:I
  .line 162
    return-void
.end method
