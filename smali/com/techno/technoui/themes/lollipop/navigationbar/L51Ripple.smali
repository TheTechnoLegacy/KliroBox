.class public Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;
.super Landroid/graphics/drawable/Drawable;
.source "L51Ripple.java"

.field private final static ANIMATION_DURATION_FADE:I = 450

.field private final static ANIMATION_DURATION_SCALE:I = 350

.field private final static GLOW_MAX_ALPHA:F = 0.2F

.field private final static GLOW_MAX_SCALE_FACTOR:F = 1.35F

.field private final mAlphaExitInterpolator:Landroid/view/animation/Interpolator;

.field private mGlowAlpha:F

.field private mGlowScale:F

.field private final mInterpolator:Landroid/view/animation/Interpolator;

.field private final mListener:Landroid/animation/AnimatorListenerAdapter;

.field private final mMaxWidth:I

.field private mPressed:Z

.field private mRipplePaint:Landroid/graphics/Paint;

.field private final mRunning:Ljava/util/HashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashSet",
      "<",
      "Landroid/animation/Animator;",
      ">;"
    }
  .end annotation
.end field

.field private final mTmp:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/animation/Animator;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(I)V
  .registers 6
  .prologue
    const/high16 v3, 0x3f800000
    const/4 v2, 0
  .line 39
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 25
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
  .line 26
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowScale:F
  .line 29
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$1;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 35
    new-instance v0, Landroid/view/animation/PathInterpolator;
    const v1, 1061997773
    invoke-direct { v0, v2, v2, v1, v3 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mAlphaExitInterpolator:Landroid/view/animation/Interpolator;
  .line 36
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRunning:Ljava/util/HashSet;
  .line 37
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mTmp:Ljava/util/ArrayList;
  .line 162
    new-instance v0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple$2;-><init>(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mListener:Landroid/animation/AnimatorListenerAdapter;
  .line 40
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mMaxWidth:I
  .line 41
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)Ljava/util/HashSet;
  .registers 2
  .prologue
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRunning:Ljava/util/HashSet;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;)Z
  .registers 2
  .prologue
  .line 18
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mPressed:Z
    return v0
.end method

.method private cancelAnimations()V
  .registers 3
  .prologue
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mTmp:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRunning:Ljava/util/HashSet;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mTmp:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/Animator;
  .line 136
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
    goto :L0
  :L1
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mTmp:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 139
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRunning:Ljava/util/HashSet;
    invoke-virtual { v0 }, Ljava/util/HashSet;->clear()V
  .line 140
    return-void
.end method

.method private enter()V
  .registers 5
  .prologue
  .line 143
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->cancelAnimations()V
  .line 144
    const v0, 1045220557
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
  .line 145
    const-string v0, "glowScale"
    const/4 v1, 2
    new-array v1, v1, [F
    fill-array-data v1, :L0
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 147
    const-wide/16 v2, 350
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 148
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 149
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 150
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRunning:Ljava/util/HashSet;
    invoke-virtual { v1, v0 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 151
    return-void
  .line 145
  :L0
  .array-data 4
    0x0
    0x3faccccd
  .end array-data
.end method

.method private exit()V
  .registers 5
  .prologue
  .line 154
    const-string v0, "glowAlpha"
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
    aput v3, v1, v2
    const/4 v2, 1
    const/4 v3, 0
    aput v3, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 155
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mAlphaExitInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 156
    const-wide/16 v2, 450
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 157
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 158
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 159
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRunning:Ljava/util/HashSet;
    invoke-virtual { v1, v0 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 160
    return-void
.end method

.method private paint()Landroid/graphics/Paint;
  .registers 3
  .prologue
  .line 44
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRipplePaint:Landroid/graphics/Paint;
    if-nez v0, :L0
  .line 45
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRipplePaint:Landroid/graphics/Paint;
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRipplePaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRipplePaint:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mRipplePaint:Landroid/graphics/Paint;
    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 11
  .prologue
    const/high16 v4, 0x3f000000
  .line 54
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L5
  .line 55
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->paint()Landroid/graphics/Paint;
    move-result-object v6
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
    const/high16 v1, 0x437f0000
    mul-float/2addr v0, v1
    float-to-int v0, v0
    invoke-virtual { v6, v0 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 57
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    int-to-float v1, v0
  .line 58
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    int-to-float v2, v0
  .line 59
    cmpl-float v0, v1, v2
    if-lez v0, :L6
    const/4 v0, 1
    move v5, v0
  :L0
  .line 60
    if-eqz v5, :L7
    move v0, v1
  :L1
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mMaxWidth:I
    int-to-float v3, v3
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowScale:F
    mul-float/2addr v0, v3
  .line 61
    mul-float/2addr v0, v4
  .line 62
    mul-float v3, v1, v4
  .line 63
    mul-float v1, v2, v4
  .line 64
    if-eqz v5, :L8
    move v4, v0
  :L2
  .line 65
    if-eqz v5, :L9
    move v2, v1
  :L3
  .line 66
    if-eqz v5, :L10
    move v0, v1
  :L4
  .line 67
    new-instance v5, Landroid/graphics/RectF;
    sub-float v7, v3, v4
    sub-float v8, v1, v2
    add-float/2addr v3, v4
    add-float/2addr v1, v2
    invoke-direct { v5, v7, v8, v3, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-virtual { p1, v5, v0, v0, v6 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  :L5
  .line 69
    return-void
  :L6
  .line 59
    const/4 v0, 0
    move v5, v0
    goto :L0
  :L7
    move v0, v2
  .line 60
    goto :L1
  :L8
    move v4, v3
  .line 64
    goto :L2
  :L9
    move v2, v0
  .line 65
    goto :L3
  :L10
    move v0, v3
  .line 66
    goto :L4
.end method

.method public getGlowAlpha()F
  .registers 2
  .prologue
  .line 90
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
    return v0
.end method

.method public getGlowScale()F
  .registers 2
  .prologue
  .line 99
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowScale:F
    return v0
.end method

.method public getOpacity()I
  .registers 2
  .prologue
  .line 81
    const/4 v0, -3
    return v0
.end method

.method public isStateful()Z
  .registers 2
  .prologue
  .line 130
    const/4 v0, 1
    return v0
.end method

.method public jumpToCurrentState()V
  .registers 1
  .prologue
  .line 125
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->cancelAnimations()V
  .line 126
    return-void
.end method

.method protected onStateChange([I)Z
  .registers 8
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 104
  .line 105
    array-length v3, p1
    move v0, v2
  :L0
    if-ge v0, v3, :L7
    aget v4, p1, v0
  .line 106
    const v5, 16842919
    if-ne v4, v5, :L4
    move v0, v1
  :L1
  .line 111
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mPressed:Z
    if-eq v0, v3, :L6
  .line 112
    if-eqz v0, :L5
  .line 113
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->enter()V
  :L2
  .line 117
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mPressed:Z
  :L3
  .line 120
    return v1
  :L4
  .line 105
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
  .line 115
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->exit()V
    goto :L2
  :L6
    move v1, v2
  .line 120
    goto :L3
  :L7
    move v0, v2
    goto :L1
.end method

.method public setAlpha(I)V
  .registers 2
  .prologue
  .line 73
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 2
  .prologue
  .line 77
    return-void
.end method

.method public setGlowAlpha(F)V
  .registers 2
  .prologue
  .line 85
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowAlpha:F
  .line 86
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->invalidateSelf()V
  .line 87
    return-void
.end method

.method public setGlowScale(F)V
  .registers 2
  .prologue
  .line 94
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->mGlowScale:F
  .line 95
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/navigationbar/L51Ripple;->invalidateSelf()V
  .line 96
    return-void
.end method
