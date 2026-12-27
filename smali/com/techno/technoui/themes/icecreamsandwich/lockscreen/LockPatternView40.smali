.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
.super Landroid/view/View;
.source "LockPatternView40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;,
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  }
.end annotation

.field private final static ASPECT_LOCK_HEIGHT:I = 2

.field private final static ASPECT_LOCK_WIDTH:I = 1

.field private final static ASPECT_SQUARE:I = 0

.field private final static MILLIS_PER_CIRCLE_ANIMATING:I = 700

.field private final static PROFILE_DRAWING:Z = false

.field final static STATUS_BAR_HEIGHT:I = 25

.field private final static TAG:Ljava/lang/String; = "LockPatternView40"

.field private mAnimatingPeriodStart:J

.field private final mArrowMatrix:Landroid/graphics/Matrix;

.field private mAspect:I

.field private mBitmapArrowGreenUp:Landroid/graphics/Bitmap;

.field private mBitmapArrowRedUp:Landroid/graphics/Bitmap;

.field private mBitmapBtnDefault:Landroid/graphics/Bitmap;

.field private mBitmapBtnTouched:Landroid/graphics/Bitmap;

.field private mBitmapCircleDefault:Landroid/graphics/Bitmap;

.field private mBitmapCircleGreen:Landroid/graphics/Bitmap;

.field private mBitmapCircleRed:Landroid/graphics/Bitmap;

.field private mBitmapHeight:I

.field private mBitmapWidth:I

.field private final mCircleMatrix:Landroid/graphics/Matrix;

.field private final mCurrentPath:Landroid/graphics/Path;

.field private mDiameterFactor:F

.field private mDrawingProfilingStarted:Z

.field private mEnableHapticFeedback:Z

.field private mHitFactor:F

.field private mInProgressX:F

.field private mInProgressY:F

.field private mInStealthMode:Z

.field private mInputEnabled:Z

.field private final mInvalidate:Landroid/graphics/Rect;

.field private mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mPathPaint:Landroid/graphics/Paint;

.field private mPattern:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;

.field private mPatternDrawLookup:[[Z

.field private mPatternInProgress:Z

.field private mSquareHeight:F

.field private mSquareWidth:F

.field private final mStrokeAlpha:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 238
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 239
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 11
  .prologue
    const/4 v7, 2
    const/high16 v3, 0xbf800000
    const/4 v6, 3
    const/4 v5, 1
    const/4 v1, 0
  .line 242
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 61
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mDrawingProfilingStarted:Z
  .line 63
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
  .line 64
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
  .line 77
    new-instance v0, Ljava/util/ArrayList;
    const/16 v2, 9
    invoke-direct { v0, v2 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
  .line 85
    filled-new-array { v6, v6 }, [I
    move-result-object v0
    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    invoke-static { v2, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Z
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
  .line 92
    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
  .line 93
    iput v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
  .line 97
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 98
    iput-boolean v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInputEnabled:Z
  .line 99
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInStealthMode:Z
  .line 100
    iput-boolean v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mEnableHapticFeedback:Z
  .line 101
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
  .line 103
    const v0, 1036831949
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mDiameterFactor:F
  .line 104
    const/16 v0, 128
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mStrokeAlpha:I
  .line 105
    const v0, 1058642330
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mHitFactor:F
  .line 119
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCurrentPath:Landroid/graphics/Path;
  .line 120
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInvalidate:Landroid/graphics/Rect;
  .line 126
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
  .line 127
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
  .line 244
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v2, "lp40_lock_pattern_view_aspect"
    const-string v3, "string"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 246
    if-nez v0, :L3
    const-string v0, "square"
  :L0
  .line 248
    const-string v2, "square"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
  .line 249
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAspect:I
  :L1
  .line 258
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setClickable(Z)V
  .line 260
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v5 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v5 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    const/4 v2, -1
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    const/16 v2, 128
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 269
    const-string v0, "ipt_btn_code_lock_default_holo"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  .line 270
    const-string v0, "ipt_btn_code_lock_touched_holo"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
  .line 271
    const-string v0, "ipt_indicator_code_lock_point_area_default_holo"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 272
    const-string v0, "ipt_indicator_code_lock_point_area_green_holo"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 273
    const-string v0, "ipt_indicator_code_lock_point_area_red_holo"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 275
    const-string v0, "ipt_indicator_code_lock_drag_direction_green_up"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  .line 276
    const-string v0, "ipt_indicator_code_lock_drag_direction_red_up"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
  .line 279
    const/4 v0, 5
    new-array v2, v0, [Landroid/graphics/Bitmap;
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    aput-object v0, v2, v1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
    aput-object v0, v2, v5
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    aput-object v0, v2, v7
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
    aput-object v0, v2, v6
    const/4 v0, 4
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleRed:Landroid/graphics/Bitmap;
    aput-object v3, v2, v0
  .line 282
    array-length v3, v2
    move v0, v1
  :L2
    if-ge v0, v3, :L7
    aget-object v1, v2, v0
  .line 283
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
  .line 284
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    invoke-static { v4, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
  .line 282
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 246
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L4
  .line 250
    const-string v2, "lock_width"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L5
  .line 251
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAspect:I
    goto/16 :L1
  :L5
  .line 252
    const-string v2, "lock_height"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 253
    iput v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAspect:I
    goto/16 :L1
  :L6
  .line 255
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAspect:I
    goto/16 :L1
  :L7
  .line 287
    return-void
.end method

.method private addCellToPattern(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;)V
  .registers 5
  .prologue
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getRow()I
    move-result v1
    aget-object v0, v0, v1
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getColumn()I
    move-result v1
    const/4 v2, 1
    aput-boolean v2, v0, v1
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 558
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->notifyCellAdded()V
  .line 559
    return-void
.end method

.method private checkForNewHit(FF)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .registers 7
  .prologue
    const/4 v0, 0
  .line 564
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getRowHit(F)I
    move-result v1
  .line 565
    if-gez v1, :L1
  :L0
  .line 576
    return-object v0
  :L1
  .line 568
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getColumnHit(F)I
    move-result v2
  .line 569
    if-ltz v2, :L0
  .line 573
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v1
    aget-boolean v3, v3, v2
    if-nez v3, :L0
  .line 576
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->of(II)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
    move-result-object v0
    goto :L0
.end method

.method private clearPatternDrawLookup()V
  .registers 6
  .prologue
    const/4 v4, 3
    const/4 v1, 0
  .line 424
    move v2, v1
  :L0
    if-ge v2, v4, :L3
    move v0, v1
  :L1
  .line 425
    if-ge v0, v4, :L2
  .line 426
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v2
    aput-boolean v1, v3, v0
  .line 425
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 424
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 429
    return-void
.end method

.method private detectAndAddHit(FF)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .registers 13
  .prologue
    const/4 v0, 0
    const/4 v9, 2
    const/4 v3, -1
    const/4 v2, 1
  .line 515
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->checkForNewHit(FF)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
    move-result-object v5
  .line 516
    if-eqz v5, :L7
  .line 520
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
  .line 521
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L4
  .line 522
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 523
    iget v1, v5, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    sub-int v6, v1, v4
  .line 524
    iget v1, v5, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    sub-int v7, v1, v4
  .line 526
    iget v1, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
  .line 527
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
  .line 529
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L1
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-eq v8, v2, :L1
  .line 530
    iget v8, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    if-lez v6, :L8
    move v1, v2
  :L0
    add-int/2addr v1, v8
  :L1
  .line 533
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L9
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    if-eq v6, v2, :L9
  .line 534
    iget v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    if-lez v7, :L2
    move v3, v2
  :L2
    add-int/2addr v0, v3
  :L3
  .line 537
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->of(II)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
    move-result-object v0
  :L4
  .line 540
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
    iget v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    aget-object v1, v1, v3
    iget v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    aget-boolean v1, v1, v3
    if-nez v1, :L5
  .line 542
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->addCellToPattern(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;)V
  :L5
  .line 544
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->addCellToPattern(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;)V
  .line 545
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mEnableHapticFeedback:Z
    if-eqz v0, :L6
  .line 546
    const/4 v0, 3
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->performHapticFeedback(II)Z
  :L6
    move-object v0, v5
  :L7
  .line 552
    return-object v0
  :L8
    move v1, v3
  .line 530
    goto :L0
  :L9
    move v0, v4
    goto :L3
.end method

.method private drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;)V
  .registers 20
  .prologue
  .line 991
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-eq v2, v3, :L2
    const/4 v2, 1
  :L0
  .line 993
    move-object/from16 v0, p5
    iget v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
  .line 994
    move-object/from16 v0, p4
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
  .line 995
    move-object/from16 v0, p5
    iget v5, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
  .line 996
    move-object/from16 v0, p4
    iget v6, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
  .line 999
    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    float-to-int v7, v7
    iget v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    sub-int/2addr v7, v8
    div-int/lit8 v7, v7, 2
  .line 1000
    iget v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    float-to-int v8, v8
    iget v9, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    sub-int/2addr v8, v9
    div-int/lit8 v8, v8, 2
  .line 1005
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  :L1
  .line 1006
    iget v9, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
  .line 1007
    iget v10, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
  .line 1010
    sub-int/2addr v3, v4
    int-to-double v12, v3
    sub-int v3, v5, v6
    int-to-double v4, v3
    invoke-static { v12, v13, v4, v5 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v4
    double-to-float v3, v4
  .line 1012
    float-to-double v4, v3
    invoke-static { v4, v5 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v4
    double-to-float v3, v4
    const/high16 v4, 0x42b40000
    add-float/2addr v3, v4
  .line 1015
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    int-to-float v5, v5
    div-float/2addr v4, v5
    const/high16 v5, 0x3f800000
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v4
  .line 1016
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    const/high16 v6, 0x3f800000
    invoke-static { v5, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v5
  .line 1017
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v7, v7
    add-float v7, v7, p2
    int-to-float v8, v8
    add-float v8, v8, p3
    invoke-virtual { v6, v7, v8 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 1018
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    div-int/lit8 v7, v7, 2
    int-to-float v7, v7
    iget v8, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    div-int/lit8 v8, v8, 2
    int-to-float v8, v8
    invoke-virtual { v6, v7, v8 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1019
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v6, v4, v5 }, Landroid/graphics/Matrix;->preScale(FF)Z
  .line 1020
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    neg-int v5, v5
    div-int/lit8 v5, v5, 2
    int-to-float v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    neg-int v6, v6
    div-int/lit8 v6, v6, 2
    int-to-float v6, v6
    invoke-virtual { v4, v5, v6 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1021
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v5, v9
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
    int-to-float v6, v10
    const/high16 v7, 0x40000000
    div-float/2addr v6, v7
    invoke-virtual { v4, v3, v5, v6 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 1022
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    sub-int v4, v9, v4
    int-to-float v4, v4
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
    const/4 v5, 0
    invoke-virtual { v3, v4, v5 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1023
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mArrowMatrix:Landroid/graphics/Matrix;
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v3, v4 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1024
    return-void
  :L2
  .line 991
    const/4 v2, 0
    goto/16 :L0
  :L3
  .line 1005
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
    goto/16 :L1
.end method

.method private drawCircle(Landroid/graphics/Canvas;IIZ)V
  .registers 13
  .prologue
    const/high16 v6, 0x40000000
    const/high16 v7, 0x3f800000
  .line 1036
    if-eqz p4, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInStealthMode:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-eq v0, v1, :L2
  :L0
  .line 1038
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 1039
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  :L1
  .line 1057
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
  .line 1058
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
  .line 1060
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
  .line 1061
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
  .line 1063
    int-to-float v2, v2
    sub-float v2, v4, v2
    div-float/2addr v2, v6
    float-to-int v2, v2
  .line 1064
    int-to-float v3, v3
    sub-float v3, v5, v3
    div-float/2addr v3, v6
    float-to-int v3, v3
  .line 1067
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    int-to-float v5, v5
    div-float/2addr v4, v5
    invoke-static { v4, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v4
  .line 1068
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    invoke-static { v5, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v5
  .line 1070
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
    add-int/2addr v2, p2
    int-to-float v2, v2
    add-int/2addr v3, p3
    int-to-float v3, v3
    invoke-virtual { v6, v2, v3 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 1071
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    div-int/lit8 v6, v6, 2
    int-to-float v6, v6
    invoke-virtual { v2, v3, v6 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1072
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v4, v5 }, Landroid/graphics/Matrix;->preScale(FF)Z
  .line 1073
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    neg-int v3, v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapHeight:I
    neg-int v4, v4
    div-int/lit8 v4, v4, 2
    int-to-float v4, v4
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1075
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1076
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCircleMatrix:Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1077
    return-void
  :L2
  .line 1040
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
    if-eqz v0, :L3
  .line 1042
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 1043
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
    goto :L1
  :L3
  .line 1044
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-ne v0, v1, :L4
  .line 1046
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 1047
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto :L1
  :L4
  .line 1048
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-eq v0, v1, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-ne v0, v1, :L6
  :L5
  .line 1051
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 1052
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto/16 :L1
  :L6
  .line 1054
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "unknown display mode "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
  .registers 6
  .prologue
  .line 290
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, p1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-static { v0, v1 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method private getCenterXForColumn(I)F
  .registers 5
  .prologue
  .line 851
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getCenterYForRow(I)F
  .registers 5
  .prologue
  .line 855
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getColumnHit(F)I
  .registers 8
  .prologue
  .line 606
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
  .line 607
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mHitFactor:F
    mul-float v2, v1, v0
  .line 609
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 610
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 612
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 613
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 617
    return v0
  :L2
  .line 610
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 617
    const/4 v0, -1
    goto :L1
.end method

.method private getRowHit(F)I
  .registers 8
  .prologue
  .line 586
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
  .line 587
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mHitFactor:F
    mul-float v2, v1, v0
  .line 589
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 590
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 592
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 593
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 597
    return v0
  :L2
  .line 590
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 597
    const/4 v0, -1
    goto :L1
.end method

.method private handleActionDown(Landroid/view/MotionEvent;)V
  .registers 10
  .prologue
    const/high16 v6, 0x40000000
  .line 819
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->resetPattern()V
  .line 820
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 821
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 822
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->detectAndAddHit(FF)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
    move-result-object v2
  .line 823
    if-eqz v2, :L2
  .line 824
    const/4 v3, 1
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
  .line 825
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    iput-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 826
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->notifyPatternStarted()V
  :L0
  .line 831
    if-eqz v2, :L1
  .line 832
    iget v3, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v3
  .line 833
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v2
  .line 835
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    div-float/2addr v4, v6
  .line 836
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    div-float/2addr v5, v6
  .line 838
    sub-float v6, v3, v4
    float-to-int v6, v6
    sub-float v7, v2, v5
    float-to-int v7, v7
    add-float/2addr v3, v4
    float-to-int v3, v3
    add-float/2addr v2, v5
    float-to-int v2, v2
    invoke-virtual { p0, v6, v7, v3, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate(IIII)V
  :L1
  .line 841
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
  .line 842
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
  .line 848
    return-void
  :L2
  .line 828
    const/4 v3, 0
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
  .line 829
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->notifyPatternCleared()V
    goto :L0
.end method

.method private handleActionMove(Landroid/view/MotionEvent;)V
  .registers 21
  .prologue
  .line 674
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v12
  .line 675
    const/4 v2, 0
    move v11, v2
  :L0
    add-int/lit8 v2, v12, 1
    if-ge v11, v2, :L22
  .line 676
    if-ge v11, v12, :L12
    move-object/from16 v0, p1
    invoke-virtual { v0, v11 }, Landroid/view/MotionEvent;->getHistoricalX(I)F
    move-result v5
  :L1
  .line 677
    if-ge v11, v12, :L13
    move-object/from16 v0, p1
    invoke-virtual { v0, v11 }, Landroid/view/MotionEvent;->getHistoricalY(I)F
    move-result v2
    move v3, v2
  :L2
  .line 678
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v13
  .line 679
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->detectAndAddHit(FF)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
    move-result-object v14
  .line 680
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v15
  .line 681
    if-eqz v14, :L3
    const/4 v2, 1
    if-ne v15, v2, :L3
  .line 682
    const/4 v2, 1
    move-object/from16 v0, p0
    iput-boolean v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
  .line 683
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->notifyPatternStarted()V
  :L3
  .line 686
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
    sub-float v2, v5, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 687
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
    sub-float v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
  .line 688
    add-float/2addr v2, v4
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    const v6, 1008981770
    mul-float/2addr v4, v6
    cmpl-float v2, v2, v4
    if-lez v2, :L11
  .line 689
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
  .line 690
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
  .line 692
    move-object/from16 v0, p0
    iput v5, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
  .line 693
    move-object/from16 v0, p0
    iput v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
  .line 695
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
    if-eqz v2, :L21
    if-lez v15, :L21
  .line 696
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    move-object/from16 v16, v0
  .line 697
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mDiameterFactor:F
    mul-float/2addr v2, v4
    const/high16 v4, 0x3f000000
    mul-float v17, v2, v4
  .line 699
    add-int/lit8 v2, v15, -1
    move-object/from16 v0, v16
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 701
    iget v4, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v8
  .line 702
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v4
  .line 709
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInvalidate:Landroid/graphics/Rect;
    move-object/from16 v18, v0
  .line 711
    cmpg-float v2, v8, v5
    if-gez v2, :L14
    move v9, v5
    move v10, v8
  :L4
  .line 719
    cmpg-float v2, v4, v3
    if-gez v2, :L15
    move v2, v3
    move v5, v4
  :L5
  .line 728
    sub-float v3, v10, v17
    float-to-int v3, v3
    sub-float v5, v5, v17
    float-to-int v5, v5
    add-float v9, v9, v17
    float-to-int v9, v9
    add-float v2, v2, v17
    float-to-int v2, v2
    move-object/from16 v0, v18
    invoke-virtual { v0, v3, v5, v9, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 731
    cmpg-float v2, v8, v7
    if-gez v2, :L16
    move v5, v7
    move v9, v8
  :L6
  .line 739
    cmpg-float v2, v4, v6
    if-gez v2, :L17
    move v2, v6
    move v3, v4
  :L7
  .line 748
    sub-float v4, v9, v17
    float-to-int v4, v4
    sub-float v3, v3, v17
    float-to-int v3, v3
    add-float v5, v5, v17
    float-to-int v5, v5
    add-float v2, v2, v17
    float-to-int v2, v2
    move-object/from16 v0, v18
    invoke-virtual { v0, v4, v3, v5, v2 }, Landroid/graphics/Rect;->union(IIII)V
  .line 752
    if-eqz v14, :L10
  .line 753
    iget v2, v14, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v6
  .line 754
    iget v2, v14, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v4
  .line 756
    const/4 v2, 2
    if-lt v15, v2, :L20
  .line 758
    add-int/lit8 v2, v15, -1
    sub-int v3, v15, v13
    sub-int/2addr v2, v3
    move-object/from16 v0, v16
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 759
    iget v3, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v7
  .line 760
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v3
  .line 762
    cmpg-float v2, v6, v7
    if-gez v2, :L18
    move v5, v7
    move v8, v6
  :L8
  .line 770
    cmpg-float v2, v4, v3
    if-gez v2, :L19
    move v2, v3
    move v7, v4
  :L9
  .line 782
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
  .line 783
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
    const/high16 v6, 0x40000000
    div-float/2addr v4, v6
  .line 785
    sub-float v6, v8, v3
    float-to-int v6, v6
    sub-float/2addr v7, v4
    float-to-int v7, v7
    add-float/2addr v3, v5
    float-to-int v3, v3
    add-float/2addr v2, v4
    float-to-int v2, v2
    move-object/from16 v0, v18
    invoke-virtual { v0, v6, v7, v3, v2 }, Landroid/graphics/Rect;->set(IIII)V
  :L10
  .line 790
    move-object/from16 v0, p0
    move-object/from16 v1, v18
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate(Landroid/graphics/Rect;)V
  :L11
  .line 675
    add-int/lit8 v2, v11, 1
    move v11, v2
    goto/16 :L0
  :L12
  .line 676
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v5
    goto/16 :L1
  :L13
  .line 677
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    move v3, v2
    goto/16 :L2
  :L14
    move v9, v8
    move v10, v5
  .line 716
    goto/16 :L4
  :L15
    move v2, v4
    move v5, v3
  .line 724
    goto/16 :L5
  :L16
    move v5, v8
    move v9, v7
  .line 736
    goto/16 :L6
  :L17
    move v2, v4
    move v3, v6
  .line 744
    goto/16 :L7
  :L18
    move v5, v6
    move v8, v7
  .line 767
    goto :L8
  :L19
    move v2, v4
    move v7, v3
  .line 775
    goto :L9
  :L20
    move v2, v4
    move v5, v6
    move v7, v4
    move v8, v6
  .line 779
    goto :L9
  :L21
  .line 792
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate()V
    goto :L11
  :L22
  .line 796
    return-void
.end method

.method private handleActionUp(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 806
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 807
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
  .line 808
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->notifyPatternDetected()V
  .line 809
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate()V
  :L0
  .line 816
    return-void
.end method

.method private notifyCellAdded()V
  .registers 3
  .prologue
  .line 376
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    if-eqz v0, :L0
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;->onPatternCellAdded(Ljava/util/List;)V
  :L0
  .line 379
    const-string v0, "lockscreen_access_pattern_cell_added"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->sendAccessEvent(Ljava/lang/String;)V
  .line 380
    return-void
.end method

.method private notifyPatternCleared()V
  .registers 2
  .prologue
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    if-eqz v0, :L0
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;->onPatternCleared()V
  :L0
  .line 400
    const-string v0, "lockscreen_access_pattern_cleared"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->sendAccessEvent(Ljava/lang/String;)V
  .line 401
    return-void
.end method

.method private notifyPatternDetected()V
  .registers 3
  .prologue
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    if-eqz v0, :L0
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;->onPatternDetected(Ljava/util/List;)V
  :L0
  .line 393
    const-string v0, "lockscreen_access_pattern_detected"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->sendAccessEvent(Ljava/lang/String;)V
  .line 394
    return-void
.end method

.method private notifyPatternStarted()V
  .registers 2
  .prologue
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    if-eqz v0, :L0
  .line 384
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;->onPatternStart()V
  :L0
  .line 386
    const-string v0, "lockscreen_access_pattern_start"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->sendAccessEvent(Ljava/lang/String;)V
  .line 387
    return-void
.end method

.method private resetPattern()V
  .registers 2
  .prologue
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 415
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPatternDrawLookup()V
  .line 416
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 417
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate()V
  .line 418
    return-void
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 457
  .line 458
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 459
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 470
    return p2
  :L1
  .line 464
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    goto :L0
  .line 459
  :L2
  .sparse-switch
    -2147483648 -> :L1
    0 -> :L0
  .end sparse-switch
.end method

.method private sendAccessEvent(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 800
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->sendAccessibilityEvent(I)V
  .line 801
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 802
    return-void
.end method

.method public clearPattern()V
  .registers 1
  .prologue
  .line 407
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->resetPattern()V
  .line 408
    return-void
.end method

.method public disableInput()V
  .registers 2
  .prologue
  .line 436
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInputEnabled:Z
  .line 437
    return-void
.end method

.method public enableInput()V
  .registers 2
  .prologue
  .line 443
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInputEnabled:Z
  .line 444
    return-void
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 2
  .prologue
  .line 482
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    mul-int/lit8 v0, v0, 3
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 2
  .prologue
  .line 476
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mBitmapWidth:I
    mul-int/lit8 v0, v0, 3
    return v0
.end method

.method public isInStealthMode()Z
  .registers 2
  .prologue
  .line 297
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInStealthMode:Z
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 304
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mEnableHapticFeedback:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 21
  .prologue
  .line 860
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
  .line 861
    invoke-virtual { v11 }, Ljava/util/ArrayList;->size()I
    move-result v12
  .line 862
    move-object/from16 v0, p0
    iget-object v13, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
  .line 864
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-ne v2, v3, :L4
  .line 869
    add-int/lit8 v2, v12, 1
    mul-int/lit16 v2, v2, 700
  .line 870
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v4
    move-object/from16 v0, p0
    iget-wide v6, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAnimatingPeriodStart:J
    sub-long/2addr v4, v6
    long-to-int v3, v4
    rem-int v4, v3, v2
  .line 872
    div-int/lit16 v5, v4, 700
  .line 874
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPatternDrawLookup()V
  .line 875
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v5, :L1
  .line 876
    invoke-virtual { v11, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 877
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getRow()I
    move-result v6
    aget-object v6, v13, v6
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getColumn()I
    move-result v2
    const/4 v7, 1
    aput-boolean v7, v6, v2
  .line 875
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L0
  :L1
  .line 882
    if-lez v5, :L7
    if-ge v5, v12, :L7
    const/4 v2, 1
  :L2
  .line 885
    if-eqz v2, :L3
  .line 886
    rem-int/lit16 v2, v4, 700
    int-to-float v2, v2
    const/high16 v3, 0x442f0000
    div-float v3, v2, v3
  .line 890
    add-int/lit8 v2, v5, -1
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 891
    iget v4, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v4
  .line 892
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v6
  .line 894
    invoke-virtual { v11, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 895
    iget v5, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
  .line 896
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v5
    sub-float/2addr v5, v4
    mul-float/2addr v5, v3
  .line 897
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
  .line 898
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v2
    sub-float/2addr v2, v6
    mul-float/2addr v2, v3
  .line 899
    add-float v3, v4, v5
    move-object/from16 v0, p0
    iput v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
  .line 900
    add-float/2addr v2, v6
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
  :L3
  .line 903
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate()V
  :L4
  .line 906
    move-object/from16 v0, p0
    iget v14, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
  .line 907
    move-object/from16 v0, p0
    iget v15, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
  .line 909
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mDiameterFactor:F
    mul-float/2addr v2, v14
    const/high16 v3, 0x3f000000
    mul-float/2addr v2, v3
  .line 910
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v3, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 912
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mCurrentPath:Landroid/graphics/Path;
    move-object/from16 v16, v0
  .line 913
    invoke-virtual/range { v16 .. v16 }, Landroid/graphics/Path;->rewind()V
  .line 916
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingTop()I
    move-result v17
  .line 917
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingLeft()I
    move-result v18
  .line 919
    const/4 v2, 0
    move v3, v2
  :L5
    const/4 v2, 3
    if-ge v3, v2, :L9
  .line 920
    move/from16 v0, v17
    int-to-float v2, v0
    int-to-float v4, v3
    mul-float/2addr v4, v15
    add-float/2addr v4, v2
  .line 922
    const/4 v2, 0
  :L6
    const/4 v5, 3
    if-ge v2, v5, :L8
  .line 923
    move/from16 v0, v18
    int-to-float v5, v0
    int-to-float v6, v2
    mul-float/2addr v6, v14
    add-float/2addr v5, v6
  .line 924
    float-to-int v5, v5
    float-to-int v6, v4
    aget-object v7, v13, v3
    aget-boolean v7, v7, v2
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v5, v6, v7 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->drawCircle(Landroid/graphics/Canvas;IIZ)V
  .line 922
    add-int/lit8 v2, v2, 1
    goto :L6
  :L7
  .line 882
    const/4 v2, 0
    goto/16 :L2
  :L8
  .line 919
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L5
  :L9
  .line 932
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInStealthMode:Z
    if-eqz v2, :L10
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-ne v2, v3, :L20
  :L10
    const/4 v2, 1
    move v8, v2
  :L11
  .line 936
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2 }, Landroid/graphics/Paint;->getFlags()I
    move-result v2
    and-int/lit8 v2, v2, 2
    if-eqz v2, :L21
    const/4 v2, 1
    move v9, v2
  :L12
  .line 937
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 938
    if-eqz v8, :L14
  .line 939
    const/4 v2, 0
    move v10, v2
  :L13
    add-int/lit8 v2, v12, -1
    if-ge v10, v2, :L14
  .line 940
    invoke-virtual { v11, v10 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 941
    add-int/lit8 v2, v10, 1
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 946
    iget v2, v7, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    aget-object v2, v13, v2
    iget v3, v7, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    aget-boolean v2, v2, v3
    if-nez v2, :L22
  :L14
  .line 957
    if-eqz v8, :L19
  .line 958
    const/4 v4, 0
  .line 959
    const/4 v2, 0
    move v3, v2
  :L15
    if-ge v3, v12, :L16
  .line 960
    invoke-virtual { v11, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 965
    iget v5, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    aget-object v5, v13, v5
    iget v6, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    aget-boolean v5, v5, v6
    if-nez v5, :L23
  :L16
  .line 980
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
    if-nez v2, :L17
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-ne v2, v3, :L18
  :L17
    if-eqz v4, :L18
  .line 982
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
    move-object/from16 v0, v16
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  :L18
  .line 984
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPathPaint:Landroid/graphics/Paint;
    move-object/from16 v0, p1
    move-object/from16 v1, v16
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L19
  .line 987
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v9 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 988
    return-void
  :L20
  .line 932
    const/4 v2, 0
    move v8, v2
    goto :L11
  :L21
  .line 936
    const/4 v2, 0
    move v9, v2
    goto :L12
  :L22
  .line 950
    move/from16 v0, v18
    int-to-float v2, v0
    iget v3, v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    int-to-float v3, v3
    mul-float/2addr v3, v14
    add-float v4, v2, v3
  .line 951
    move/from16 v0, v17
    int-to-float v2, v0
    iget v3, v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    int-to-float v3, v3
    mul-float/2addr v3, v15
    add-float v5, v2, v3
    move-object/from16 v2, p0
    move-object/from16 v3, p1
  .line 953
    invoke-direct/range { v2 .. v7 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;)V
  .line 939
    add-int/lit8 v2, v10, 1
    move v10, v2
    goto/16 :L13
  :L23
  .line 968
    const/4 v4, 1
  .line 970
    iget v5, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v5
  .line 971
    iget v2, v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v2
  .line 972
    if-nez v3, :L25
  .line 973
    move-object/from16 v0, v16
    invoke-virtual { v0, v5, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  :L24
  .line 959
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto/16 :L15
  :L25
  .line 975
    move-object/from16 v0, v16
    invoke-virtual { v0, v5, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L24
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 622
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 623
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 624
    packed-switch v0, :L5
  :L0
  .line 635
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 636
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 638
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
  :L2
  .line 626
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 629
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 632
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 624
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
  .line 487
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getSuggestedMinimumWidth()I
    move-result v0
  .line 488
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getSuggestedMinimumHeight()I
    move-result v2
  .line 489
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->resolveMeasured(II)I
    move-result v1
  .line 490
    invoke-direct { p0, p2, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->resolveMeasured(II)I
    move-result v0
  .line 492
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAspect:I
    packed-switch v2, :L4
    move v2, v1
  :L0
  .line 504
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setMeasuredDimension(II)V
  .line 505
    return-void
  :L1
  .line 494
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v0, v1
    move v2, v1
  .line 495
    goto :L0
  :L2
  .line 497
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    move v2, v1
  .line 498
    goto :L0
  :L3
  .line 500
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v2, v1
    goto :L0
  .line 492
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
  .line 448
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingLeft()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 449
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareWidth:F
  .line 451
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingTop()I
    move-result v0
    sub-int v0, p2, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
  .line 452
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mSquareHeight:F
  .line 453
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 643
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInputEnabled:Z
    if-eqz v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->isEnabled()Z
    move-result v2
    if-nez v2, :L2
  :L0
    move v0, v1
  :L1
  .line 668
    return v0
  :L2
  .line 647
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L7
    move v0, v1
  .line 668
    goto :L1
  :L3
  .line 649
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->handleActionDown(Landroid/view/MotionEvent;)V
    goto :L1
  :L4
  .line 652
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->handleActionUp(Landroid/view/MotionEvent;)V
    goto :L1
  :L5
  .line 655
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->handleActionMove(Landroid/view/MotionEvent;)V
    goto :L1
  :L6
  .line 658
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->resetPattern()V
  .line 659
    iput-boolean v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternInProgress:Z
  .line 660
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->notifyPatternCleared()V
    goto :L1
  .line 647
  :L7
  .packed-switch 0
    :L3
    :L4
    :L5
    :L6
  .end packed-switch
.end method

.method public setDisplayMode(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;)V
  .registers 4
  .prologue
  .line 360
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDisplayMode:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 361
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    if-ne p1, v0, :L1
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
  .line 363
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "you must have a pattern to animate if you want to set the display mode to animate"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 366
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mAnimatingPeriodStart:J
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 368
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getColumn()I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterXForColumn(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressX:F
  .line 369
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getRow()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->getCenterYForRow(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInProgressY:F
  .line 370
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPatternDrawLookup()V
  :L1
  .line 372
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->invalidate()V
  .line 373
    return-void
.end method

.method public setInStealthMode(Z)V
  .registers 2
  .prologue
  .line 314
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mInStealthMode:Z
  .line 315
    return-void
.end method

.method public setOnPatternListener(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;)V
  .registers 2
  .prologue
  .line 333
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mOnPatternListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$OnPatternListener;
  .line 334
    return-void
.end method

.method public setPattern(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 345
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->clearPatternDrawLookup()V
  .line 346
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;
  .line 347
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mPatternDrawLookup:[[Z
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getRow()I
    move-result v3
    aget-object v2, v2, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$Cell;->getColumn()I
    move-result v0
    const/4 v3, 1
    aput-boolean v3, v2, v0
    goto :L0
  :L1
  .line 350
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->setDisplayMode(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;)V
  .line 351
    return-void
.end method

.method public setTactileFeedbackEnabled(Z)V
  .registers 2
  .prologue
  .line 324
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;->mEnableHapticFeedback:Z
  .line 325
    return-void
.end method
