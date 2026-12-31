.class public Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;
.super Landroid/view/View;
.source "LockPatternView51.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;,
    Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;,
    Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;,
    Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  }
.end annotation

.field private final static ASPECT_LOCK_HEIGHT:I = 2

.field private final static ASPECT_LOCK_WIDTH:I = 1

.field private final static ASPECT_SQUARE:I = 0

.field private final static DRAG_THRESHHOLD:F = 0.0F

.field private final static MILLIS_PER_CIRCLE_ANIMATING:I = 700

.field private final static PROFILE_DRAWING:Z

.field private mAnimatingPeriodStart:J

.field private mAspect:I

.field private final mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;

.field private final mCurrentPath:Landroid/graphics/Path;

.field private final mDotSize:I

.field private final mDotSizeActivated:I

.field private mDrawingProfilingStarted:Z

.field private mEnableHapticFeedback:Z

.field private mErrorColor:I

.field private mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mHitFactor:F

.field private mInProgressX:F

.field private mInProgressY:F

.field private mInStealthMode:Z

.field private mInputEnabled:Z

.field private final mInvalidate:Landroid/graphics/Rect;

.field private mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mPathPaint:Landroid/graphics/Paint;

.field private final mPathWidth:I

.field private mPattern:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;

.field private mPatternDrawLookup:[[Z

.field private mPatternInProgress:Z

.field private mRegularColor:I

.field private mSquareHeight:F

.field private mSquareWidth:F

.field private mSuccessColor:I

.field private final mTmpInvalidateRect:Landroid/graphics/Rect;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 244
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 245
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 10
  .prologue
    const/4 v6, -1
    const/high16 v4, 0xbf800000
    const/4 v5, 3
    const/4 v1, 0
    const/4 v3, 1
  .line 248
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 64
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDrawingProfilingStarted:Z
  .line 66
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPaint:Landroid/graphics/Paint;
  .line 67
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
  .line 83
    new-instance v0, Ljava/util/ArrayList;
    const/16 v2, 9
    invoke-direct { v0, v2 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
  .line 91
    filled-new-array { v5, v5 }, [I
    move-result-object v0
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    invoke-static { v2, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Z
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
  .line 98
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
  .line 99
    iput v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
  .line 103
    sget-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Correct:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
  .line 104
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInputEnabled:Z
  .line 105
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInStealthMode:Z
  .line 106
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mEnableHapticFeedback:Z
  .line 107
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
  .line 109
    const v0, 1058642330
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mHitFactor:F
  .line 114
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCurrentPath:Landroid/graphics/Path;
  .line 115
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInvalidate:Landroid/graphics/Rect;
  .line 116
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mTmpInvalidateRect:Landroid/graphics/Rect;
  .line 252
    const-string v0, "square"
    const-string v2, "square"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 253
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAspect:I
  :L0
  .line 262
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setClickable(Z)V
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 268
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mRegularColor:I
  .line 269
    const v0, -765666
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mErrorColor:I
  .line 270
    iput v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSuccessColor:I
  .line 272
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mRegularColor:I
  .line 273
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 279
    const/high16 v0, 0x40400000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathWidth:I
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathWidth:I
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 282
    const/high16 v0, 0x41400000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSize:I
  .line 283
    const/high16 v0, 0x41e00000
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v2
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSizeActivated:I
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 288
    filled-new-array { v5, v5 }, [I
    move-result-object v0
    const-class v2, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    invoke-static { v2, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    move v2, v1
  :L1
  .line 289
    if-ge v2, v5, :L7
    move v0, v1
  :L2
  .line 290
    if-ge v0, v5, :L6
  .line 291
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    aget-object v3, v3, v2
    new-instance v4, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    invoke-direct { v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;-><init>()V
    aput-object v4, v3, v0
  .line 292
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    aget-object v3, v3, v2
    aget-object v3, v3, v0
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSize:I
    int-to-float v4, v4
    iput v4, v3, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->size:F
  .line 290
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 254
    const-string v0, "lock_width"
    const-string v2, "square"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 255
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAspect:I
    goto/16 :L0
  :L4
  .line 256
    const-string v0, "lock_height"
    const-string v2, "square"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 257
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAspect:I
    goto/16 :L0
  :L5
  .line 259
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAspect:I
    goto/16 :L0
  :L6
  .line 289
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L1
  :L7
  .line 296
    const v0, 17563661
  .line 297
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 298
    const v0, 17563662
  .line 299
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 300
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;)I
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSizeActivated:I
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;)I
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSize:I
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;)Landroid/view/animation/Interpolator;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
  .registers 9
  .prologue
  .line 51
    invoke-direct/range { p0 .. p7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startSizeAnimation(FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
    return-void
.end method

.method private addCellToPattern(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;)V
  .registers 5
  .prologue
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getRow()I
    move-result v1
    aget-object v0, v0, v1
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getColumn()I
    move-result v1
    const/4 v2, 1
    aput-boolean v2, v0, v1
  .line 558
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 559
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInStealthMode:Z
    if-nez v0, :L0
  .line 560
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startCellActivatedAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;)V
  :L0
  .line 562
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->notifyCellAdded()V
  .line 563
    return-void
.end method

.method private calculateLastSegmentAlpha(FFFF)F
  .registers 9
  .prologue
  .line 990
    sub-float v0, p1, p3
  .line 991
    sub-float v1, p2, p4
  .line 992
    mul-float/2addr v0, v0
    mul-float/2addr v1, v1
    add-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
  .line 993
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
    div-float/2addr v0, v1
  .line 994
    const/high16 v1, 0x3f800000
    const/4 v2, 0
    const v3, 1050253722
    sub-float/2addr v0, v3
    const/high16 v3, 0x40800000
    mul-float/2addr v0, v3
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
.end method

.method private cancelLineAnimations()V
  .registers 8
  .prologue
    const/4 v6, 3
    const/4 v1, 0
    const/4 v5, 1
  .line 821
    move v2, v1
  :L0
    if-ge v2, v6, :L4
    move v0, v1
  :L1
  .line 822
    if-ge v0, v6, :L3
  .line 823
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    aget-object v3, v3, v2
    aget-object v3, v3, v0
  .line 824
    iget-object v4, v3, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineAnimator:Landroid/animation/ValueAnimator;
    if-eqz v4, :L2
  .line 825
    iget-object v4, v3, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v4 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 826
    iput v5, v3, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndX:F
  .line 827
    iput v5, v3, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndY:F
  :L2
  .line 822
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
  .line 821
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L4
  .line 831
    return-void
.end method

.method private checkForNewHit(FF)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .registers 7
  .prologue
    const/4 v0, 0
  .line 629
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getRowHit(F)I
    move-result v1
  .line 630
    if-gez v1, :L1
  :L0
  .line 641
    return-object v0
  :L1
  .line 633
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getColumnHit(F)I
    move-result v2
  .line 634
    if-ltz v2, :L0
  .line 638
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v1
    aget-boolean v3, v3, v2
    if-nez v3, :L0
  .line 641
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->of(II)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    move-result-object v0
    goto :L0
.end method

.method private clearPatternDrawLookup()V
  .registers 6
  .prologue
    const/4 v4, 3
    const/4 v1, 0
  .line 437
    move v2, v1
  :L0
    if-ge v2, v4, :L3
    move v0, v1
  :L1
  .line 438
    if-ge v0, v4, :L2
  .line 439
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v2
    aput-boolean v1, v3, v0
  .line 438
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 437
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 442
    return-void
.end method

.method private detectAndAddHit(FF)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .registers 13
  .prologue
    const/4 v0, 0
    const/4 v9, 2
    const/4 v3, -1
    const/4 v2, 1
  .line 516
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->checkForNewHit(FF)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    move-result-object v5
  .line 517
    if-eqz v5, :L7
  .line 521
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
  .line 522
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L4
  .line 523
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 524
    iget v1, v5, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    sub-int v6, v1, v4
  .line 525
    iget v1, v5, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    sub-int v7, v1, v4
  .line 527
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
  .line 528
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
  .line 530
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L1
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-eq v8, v2, :L1
  .line 531
    iget v8, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    if-lez v6, :L8
    move v1, v2
  :L0
    add-int/2addr v1, v8
  :L1
  .line 534
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L9
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    if-eq v6, v2, :L9
  .line 535
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    if-lez v7, :L2
    move v3, v2
  :L2
    add-int/2addr v0, v3
  :L3
  .line 538
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->of(II)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    move-result-object v0
  :L4
  .line 541
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    aget-object v1, v1, v3
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    aget-boolean v1, v1, v3
    if-nez v1, :L5
  .line 543
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->addCellToPattern(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;)V
  :L5
  .line 545
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->addCellToPattern(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;)V
  .line 546
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mEnableHapticFeedback:Z
    if-eqz v0, :L6
  .line 547
    const/4 v0, 3
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->performHapticFeedback(II)Z
  :L6
    move-object v0, v5
  :L7
  .line 553
    return-object v0
  :L8
    move v1, v3
  .line 531
    goto :L0
  :L9
    move v0, v4
    goto :L3
.end method

.method private drawCircle(Landroid/graphics/Canvas;FFFZF)V
  .registers 9
  .prologue
  .line 1017
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCurrentColor(Z)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1018
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPaint:Landroid/graphics/Paint;
    const/high16 v1, 0x437f0000
    mul-float/2addr v1, p6
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 1019
    const/high16 v0, 0x40000000
    div-float v0, p4, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, p3, v0, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 1020
    return-void
.end method

.method private getCenterXForColumn(I)F
  .registers 5
  .prologue
  .line 865
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getCenterYForRow(I)F
  .registers 5
  .prologue
  .line 869
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareHeight:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareHeight:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getColumnHit(F)I
  .registers 8
  .prologue
  .line 671
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
  .line 672
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mHitFactor:F
    mul-float v2, v1, v0
  .line 674
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 675
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 677
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 678
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 682
    return v0
  :L2
  .line 675
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 682
    const/4 v0, -1
    goto :L1
.end method

.method private getCurrentColor(Z)I
  .registers 5
  .prologue
  .line 998
    if-eqz p1, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInStealthMode:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
    if-eqz v0, :L2
  :L0
  .line 1000
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mRegularColor:I
  :L1
  .line 1006
    return v0
  :L2
  .line 1001
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Wrong:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    if-ne v0, v1, :L3
  .line 1003
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mErrorColor:I
    goto :L1
  :L3
  .line 1004
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Correct:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    if-eq v0, v1, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Animate:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    if-ne v0, v1, :L5
  :L4
  .line 1006
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSuccessColor:I
    goto :L1
  :L5
  .line 1008
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "unknown display mode "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private getRowHit(F)I
  .registers 8
  .prologue
  .line 651
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareHeight:F
  .line 652
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mHitFactor:F
    mul-float v2, v1, v0
  .line 654
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 655
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 657
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 658
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 662
    return v0
  :L2
  .line 655
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 662
    const/4 v0, -1
    goto :L1
.end method

.method private handleActionDown(Landroid/view/MotionEvent;)V
  .registers 10
  .prologue
    const/high16 v6, 0x40000000
  .line 833
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->resetPattern()V
  .line 834
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 835
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 836
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->detectAndAddHit(FF)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    move-result-object v2
  .line 837
    if-eqz v2, :L2
  .line 838
    const/4 v3, 1
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
  .line 839
    sget-object v3, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Correct:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
  .line 840
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->notifyPatternStarted()V
  :L0
  .line 845
    if-eqz v2, :L1
  .line 846
    iget v3, v2, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v3
  .line 847
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v2
  .line 849
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
    div-float/2addr v4, v6
  .line 850
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareHeight:F
    div-float/2addr v5, v6
  .line 852
    sub-float v6, v3, v4
    float-to-int v6, v6
    sub-float v7, v2, v5
    float-to-int v7, v7
    add-float/2addr v3, v4
    float-to-int v3, v3
    add-float/2addr v2, v5
    float-to-int v2, v2
    invoke-virtual { p0, v6, v7, v3, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate(IIII)V
  :L1
  .line 855
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
  .line 856
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
  .line 862
    return-void
  :L2
  .line 841
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
    if-eqz v3, :L0
  .line 842
    const/4 v3, 0
    iput-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
  .line 843
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->notifyPatternCleared()V
    goto :L0
.end method

.method private handleActionMove(Landroid/view/MotionEvent;)V
  .registers 15
  .prologue
  .line 741
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathWidth:I
    int-to-float v7, v0
  .line 742
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v8
  .line 743
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mTmpInvalidateRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->setEmpty()V
  .line 744
    const/4 v2, 0
  .line 745
    const/4 v0, 0
    move v6, v0
  :L0
    add-int/lit8 v0, v8, 1
    if-ge v6, v0, :L10
  .line 746
    if-ge v6, v8, :L8
    invoke-virtual { p1, v6 }, Landroid/view/MotionEvent;->getHistoricalX(I)F
    move-result v0
    move v3, v0
  :L1
  .line 747
    if-ge v6, v8, :L9
    invoke-virtual { p1, v6 }, Landroid/view/MotionEvent;->getHistoricalY(I)F
    move-result v0
    move v1, v0
  :L2
  .line 748
    invoke-direct { p0, v3, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->detectAndAddHit(FF)Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    move-result-object v9
  .line 749
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 750
    if-eqz v9, :L3
    const/4 v0, 1
    if-ne v4, v0, :L3
  .line 751
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
  .line 752
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->notifyPatternStarted()V
  :L3
  .line 755
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
    sub-float v0, v3, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 756
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
    sub-float v5, v1, v5
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
  .line 757
    const/4 v10, 0
    cmpl-float v0, v0, v10
    if-gtz v0, :L4
    const/4 v0, 0
    cmpl-float v0, v5, v0
    if-lez v0, :L5
  :L4
  .line 758
    const/4 v0, 1
    move v2, v0
  :L5
  .line 761
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
    if-eqz v0, :L7
    if-lez v4, :L7
  .line 762
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
  .line 763
    add-int/lit8 v4, v4, -1
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 764
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v4
  .line 765
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v0
  .line 768
    invoke-static { v4, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v5
    sub-float/2addr v5, v7
  .line 769
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    add-float v4, v3, v7
  .line 770
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    sub-float/2addr v3, v7
  .line 771
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    add-float/2addr v0, v7
  .line 774
    if-eqz v9, :L12
  .line 775
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
    const/high16 v10, 0x3f000000
    mul-float/2addr v1, v10
  .line 776
    iget v10, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareHeight:F
    const/high16 v11, 0x3f000000
    mul-float/2addr v10, v11
  .line 777
    iget v11, v9, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    invoke-direct { p0, v11 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v11
  .line 778
    iget v9, v9, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    invoke-direct { p0, v9 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v9
  .line 780
    sub-float v12, v11, v1
    invoke-static { v12, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v5
  .line 781
    add-float/2addr v1, v11
    invoke-static { v1, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v4
  .line 782
    sub-float v1, v9, v10
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v1
  .line 783
    add-float v3, v9, v10
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  :L6
  .line 787
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mTmpInvalidateRect:Landroid/graphics/Rect;
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 788
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  .line 787
    invoke-virtual { v3, v5, v1, v4, v0 }, Landroid/graphics/Rect;->union(IIII)V
  :L7
  .line 745
    add-int/lit8 v0, v6, 1
    move v6, v0
    goto/16 :L0
  :L8
  .line 746
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    move v3, v0
    goto/16 :L1
  :L9
  .line 747
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    move v1, v0
    goto/16 :L2
  :L10
  .line 791
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
  .line 792
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
  .line 795
    if-eqz v2, :L11
  .line 796
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInvalidate:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mTmpInvalidateRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V
  .line 797
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInvalidate:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate(Landroid/graphics/Rect;)V
  .line 798
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInvalidate:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mTmpInvalidateRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
  :L11
  .line 800
    return-void
  :L12
    move v1, v3
    goto :L6
.end method

.method private handleActionUp(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 807
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 808
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
  .line 809
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->cancelLineAnimations()V
  .line 810
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->notifyPatternDetected()V
  .line 811
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate()V
  :L0
  .line 818
    return-void
.end method

.method private notifyCellAdded()V
  .registers 3
  .prologue
  .line 389
    const-string v0, "lockscreen_access_pattern_cell_added"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->sendAccessEvent(Ljava/lang/String;)V
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    if-eqz v0, :L0
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;->onPatternCellAdded(Ljava/util/List;)V
  :L0
  .line 393
    return-void
.end method

.method private notifyPatternCleared()V
  .registers 2
  .prologue
  .line 410
    const-string v0, "lockscreen_access_pattern_cleared"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->sendAccessEvent(Ljava/lang/String;)V
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    if-eqz v0, :L0
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;->onPatternCleared()V
  :L0
  .line 414
    return-void
.end method

.method private notifyPatternDetected()V
  .registers 3
  .prologue
  .line 403
    const-string v0, "lockscreen_access_pattern_detected"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->sendAccessEvent(Ljava/lang/String;)V
  .line 404
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    if-eqz v0, :L0
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;->onPatternDetected(Ljava/util/List;)V
  :L0
  .line 407
    return-void
.end method

.method private notifyPatternStarted()V
  .registers 2
  .prologue
  .line 396
    const-string v0, "lockscreen_access_pattern_start"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->sendAccessEvent(Ljava/lang/String;)V
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    if-eqz v0, :L0
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;->onPatternStart()V
  :L0
  .line 400
    return-void
.end method

.method private resetPattern()V
  .registers 2
  .prologue
  .line 427
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 428
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->clearPatternDrawLookup()V
  .line 429
    sget-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Correct:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
  .line 430
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate()V
  .line 431
    return-void
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 470
  .line 471
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 472
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 483
    return p2
  :L1
  .line 477
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    goto :L0
  .line 472
  :L2
  .sparse-switch
    -2147483648 -> :L1
    0 -> :L0
  .end sparse-switch
.end method

.method private sendAccessEvent(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 803
    return-void
.end method

.method private startCellActivatedAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;)V
  .registers 14
  .prologue
  .line 566
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    aget-object v0, v0, v1
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    aget-object v7, v0, v1
  .line 567
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSize:I
    int-to-float v2, v0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mDotSizeActivated:I
    int-to-float v3, v0
    const-wide/16 v4, 96
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mLinearOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    new-instance v8, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;
    invoke-direct { v8, p0, v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;)V
    move-object v1, p0
    invoke-direct/range { v1 .. v8 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startSizeAnimation(FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
  .line 575
    iget v8, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
    iget v9, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
  .line 576
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v10
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v11
    move-object v6, p0
  .line 575
    invoke-direct/range { v6 .. v11 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->startLineEndAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;FFFF)V
  .line 577
    return-void
.end method

.method private startLineEndAnimation(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;FFFF)V
  .registers 14
  .prologue
  .line 581
    const/4 v0, 2
    new-array v0, v0, [F
    fill-array-data v0, :L0
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v7
  .line 582
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p4
    move v5, p3
    move v6, p5
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;FFFF)V
    invoke-virtual { v7, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 591
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$3;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$3;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;)V
    invoke-virtual { v7, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v7, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 598
    const-wide/16 v0, 100
    invoke-virtual { v7, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 599
    invoke-virtual { v7 }, Landroid/animation/ValueAnimator;->start()V
  .line 600
    iput-object v7, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineAnimator:Landroid/animation/ValueAnimator;
  .line 601
    return-void
  .line 581
  :L0
  .array-data 4
    0x0
    0x3f800000
  .end array-data
.end method

.method private startSizeAnimation(FFJLandroid/view/animation/Interpolator;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;Ljava/lang/Runnable;)V
  .registers 11
  .prologue
  .line 605
    const/4 v0, 2
    new-array v0, v0, [F
    const/4 v1, 0
    aput p1, v0, v1
    const/4 v1, 1
    aput p2, v0, v1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 606
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;
    invoke-direct { v1, p0, p6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$4;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 613
    if-eqz p7, :L0
  .line 614
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$5;
    invoke-direct { v1, p0, p7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$5;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L0
  .line 621
    invoke-virtual { v0, p5 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 622
    invoke-virtual { v0, p3, p4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 623
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 624
    return-void
.end method

.method public clearPattern()V
  .registers 1
  .prologue
  .line 420
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->resetPattern()V
  .line 421
    return-void
.end method

.method public disableInput()V
  .registers 2
  .prologue
  .line 449
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInputEnabled:Z
  .line 450
    return-void
.end method

.method public enableInput()V
  .registers 2
  .prologue
  .line 456
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInputEnabled:Z
  .line 457
    return-void
.end method

.method public getCellStates()[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
  .registers 2
  .prologue
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    return-object v0
.end method

.method public isInStealthMode()Z
  .registers 2
  .prologue
  .line 310
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInStealthMode:Z
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 317
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mEnableHapticFeedback:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 16
  .prologue
  .line 874
    iget-object v9, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
  .line 875
    invoke-virtual { v9 }, Ljava/util/ArrayList;->size()I
    move-result v10
  .line 876
    iget-object v11, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
  .line 878
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Animate:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    if-ne v0, v1, :L4
  .line 883
    add-int/lit8 v0, v10, 1
    mul-int/lit16 v0, v0, 700
  .line 884
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v2
    iget-wide v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAnimatingPeriodStart:J
    sub-long/2addr v2, v4
    long-to-int v1, v2
    rem-int v2, v1, v0
  .line 886
    div-int/lit16 v3, v2, 700
  .line 888
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->clearPatternDrawLookup()V
  .line 889
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v3, :L1
  .line 890
    invoke-virtual { v9, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 891
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getRow()I
    move-result v4
    aget-object v4, v11, v4
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getColumn()I
    move-result v0
    const/4 v5, 1
    aput-boolean v5, v4, v0
  .line 889
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 896
    if-lez v3, :L7
    if-ge v3, v10, :L7
    const/4 v0, 1
  :L2
  .line 899
    if-eqz v0, :L3
  .line 900
    rem-int/lit16 v0, v2, 700
    int-to-float v0, v0
    const/high16 v1, 0x442f0000
    div-float v1, v0, v1
  .line 904
    add-int/lit8 v0, v3, -1
    invoke-virtual { v9, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 905
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v2
  .line 906
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v4
  .line 908
    invoke-virtual { v9, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 909
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
  .line 910
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v3
    sub-float/2addr v3, v2
    mul-float/2addr v3, v1
  .line 911
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
  .line 912
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v0
    sub-float/2addr v0, v4
    mul-float/2addr v0, v1
  .line 913
    add-float v1, v2, v3
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
  .line 914
    add-float/2addr v0, v4
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
  :L3
  .line 917
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate()V
  :L4
  .line 920
    iget-object v12, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCurrentPath:Landroid/graphics/Path;
  .line 921
    invoke-virtual { v12 }, Landroid/graphics/Path;->rewind()V
  .line 924
    const/4 v0, 0
    move v8, v0
  :L5
    const/4 v0, 3
    if-ge v8, v0, :L9
  .line 925
    invoke-direct { p0, v8 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v13
  .line 926
    const/4 v0, 0
    move v7, v0
  :L6
    const/4 v0, 3
    if-ge v7, v0, :L8
  .line 927
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    aget-object v0, v0, v8
    aget-object v0, v0, v7
  .line 928
    invoke-direct { p0, v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v1
  .line 929
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->size:F
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->scale:F
    mul-float v4, v2, v3
  .line 930
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->translateY:F
  .line 931
    float-to-int v1, v1
    int-to-float v2, v1
    float-to-int v1, v13
    int-to-float v1, v1
    add-float/2addr v3, v1
    aget-object v1, v11, v8
    aget-boolean v5, v1, v7
    iget v6, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->alpha:F
    move-object v0, p0
    move-object v1, p1
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->drawCircle(Landroid/graphics/Canvas;FFFZF)V
  .line 926
    add-int/lit8 v0, v7, 1
    move v7, v0
    goto :L6
  :L7
  .line 896
    const/4 v0, 0
    goto :L2
  :L8
  .line 924
    add-int/lit8 v0, v8, 1
    move v8, v0
    goto :L5
  :L9
  .line 939
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInStealthMode:Z
    if-nez v0, :L15
    const/4 v0, 1
  :L10
  .line 941
    if-eqz v0, :L14
  .line 942
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCurrentColor(Z)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 944
    const/4 v5, 0
  .line 945
    const/4 v3, 0
  .line 946
    const/4 v2, 0
  .line 947
    const/4 v0, 0
    move v1, v0
    move v4, v3
    move v6, v5
  :L11
    if-ge v1, v10, :L12
  .line 948
    invoke-virtual { v9, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 953
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    aget-object v3, v11, v3
    iget v5, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    aget-boolean v3, v3, v5
    if-nez v3, :L16
  :L12
  .line 976
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
    if-nez v0, :L13
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Animate:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    if-ne v0, v1, :L14
  :L13
    if-eqz v6, :L14
  .line 978
    invoke-virtual { v12 }, Landroid/graphics/Path;->rewind()V
  .line 979
    invoke-virtual { v12, v4, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 980
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
    invoke-virtual { v12, v0, v1 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 982
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
    invoke-direct { p0, v1, v3, v4, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->calculateLastSegmentAlpha(FFFF)F
    move-result v1
    const/high16 v2, 0x437f0000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 984
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v12, v0 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L14
  .line 987
    return-void
  :L15
  .line 939
    const/4 v0, 0
    goto :L10
  :L16
  .line 956
    const/4 v6, 1
  .line 958
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v5
  .line 959
    iget v3, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v3
  .line 960
    if-eqz v1, :L18
  .line 961
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mCellStates:[[Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;
    iget v8, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->row:I
    aget-object v7, v7, v8
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->column:I
    aget-object v0, v7, v0
  .line 962
    invoke-virtual { v12 }, Landroid/graphics/Path;->rewind()V
  .line 963
    invoke-virtual { v12, v4, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 964
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndX:F
    const/4 v4, 1
    cmpl-float v2, v2, v4
    if-eqz v2, :L19
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndY:F
    const/4 v4, 1
    cmpl-float v2, v2, v4
    if-eqz v2, :L19
  .line 965
    iget v2, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndX:F
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$CellState;->lineEndY:F
    invoke-virtual { v12, v2, v0 }, Landroid/graphics/Path;->lineTo(FF)V
  :L17
  .line 969
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v12, v0 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L18
  .line 947
    add-int/lit8 v0, v1, 1
    move v1, v0
    move v2, v3
    move v4, v5
    goto/16 :L11
  :L19
  .line 967
    invoke-virtual { v12, v5, v3 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L17
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 687
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 688
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 689
    packed-switch v0, :L5
  :L0
  .line 700
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 701
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 703
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
  :L2
  .line 691
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 694
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 697
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 689
  :L5
  .packed-switch 7
    :L3
    :L0
    :L2
    :L4
  .end packed-switch
.end method

.method protected onMeasure(II)V
  .registers 6
  .prologue
  .line 488
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getSuggestedMinimumWidth()I
    move-result v0
  .line 489
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getSuggestedMinimumHeight()I
    move-result v2
  .line 490
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->resolveMeasured(II)I
    move-result v1
  .line 491
    invoke-direct { p0, p2, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->resolveMeasured(II)I
    move-result v0
  .line 493
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAspect:I
    packed-switch v2, :L4
    move v2, v1
  :L0
  .line 505
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setMeasuredDimension(II)V
  .line 506
    return-void
  :L1
  .line 495
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v0, v1
    move v2, v1
  .line 496
    goto :L0
  :L2
  .line 498
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    move v2, v1
  .line 499
    goto :L0
  :L3
  .line 501
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v2, v1
    goto :L0
  .line 493
  :L4
  .packed-switch 0
    :L1
    :L2
    :L3
  .end packed-switch
.end method

.method protected onSizeChanged(IIII)V
  .registers 8
  .prologue
    const/high16 v2, 0x40400000
  .line 461
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingLeft()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 462
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareWidth:F
  .line 464
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingTop()I
    move-result v0
    sub-int v0, p2, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
  .line 465
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mSquareHeight:F
  .line 466
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 708
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInputEnabled:Z
    if-eqz v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->isEnabled()Z
    move-result v2
    if-nez v2, :L2
  :L0
    move v0, v1
  :L1
  .line 735
    return v0
  :L2
  .line 712
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L7
    move v0, v1
  .line 735
    goto :L1
  :L3
  .line 714
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->handleActionDown(Landroid/view/MotionEvent;)V
    goto :L1
  :L4
  .line 717
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->handleActionUp(Landroid/view/MotionEvent;)V
    goto :L1
  :L5
  .line 720
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->handleActionMove(Landroid/view/MotionEvent;)V
    goto :L1
  :L6
  .line 723
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
    if-eqz v2, :L1
  .line 724
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternInProgress:Z
  .line 725
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->resetPattern()V
  .line 726
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->notifyPatternCleared()V
    goto :L1
  .line 712
  :L7
  .packed-switch 0
    :L3
    :L4
    :L5
    :L6
  .end packed-switch
.end method

.method public setDisplayMode(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;)V
  .registers 4
  .prologue
  .line 373
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDisplayMode:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
  .line 374
    sget-object v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;->Animate:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;
    if-ne p1, v0, :L1
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
  .line 376
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "you must have a pattern to animate if you want to set the display mode to animate"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 379
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mAnimatingPeriodStart:J
  .line 380
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 381
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getColumn()I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterXForColumn(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressX:F
  .line 382
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getRow()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->getCenterYForRow(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInProgressY:F
  .line 383
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->clearPatternDrawLookup()V
  :L1
  .line 385
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->invalidate()V
  .line 386
    return-void
.end method

.method public setInStealthMode(Z)V
  .registers 2
  .prologue
  .line 327
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mInStealthMode:Z
  .line 328
    return-void
.end method

.method public setOnPatternListener(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;)V
  .registers 2
  .prologue
  .line 346
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mOnPatternListener:Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$OnPatternListener;
  .line 347
    return-void
.end method

.method public setPattern(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 358
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->clearPatternDrawLookup()V
  .line 359
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
  .line 360
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mPatternDrawLookup:[[Z
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getRow()I
    move-result v3
    aget-object v2, v2, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getColumn()I
    move-result v0
    const/4 v3, 1
    aput-boolean v3, v2, v0
    goto :L0
  :L1
  .line 363
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->setDisplayMode(Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$DisplayMode;)V
  .line 364
    return-void
.end method

.method public setTactileFeedbackEnabled(Z)V
  .registers 2
  .prologue
  .line 337
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51;->mEnableHapticFeedback:Z
  .line 338
    return-void
.end method
