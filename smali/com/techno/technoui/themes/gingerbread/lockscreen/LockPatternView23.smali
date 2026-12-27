.class public Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;
.super Landroid/view/View;
.source "LockPatternView23.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;,
    Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;,
    Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  }
.end annotation

.field private final static ASPECT_LOCK_HEIGHT:I = 2

.field private final static ASPECT_LOCK_WIDTH:I = 1

.field private final static ASPECT_SQUARE:I = 0

.field private final static DEFAULT_VIBE_PATTERN:[J

.field private final static MILLIS_PER_CIRCLE_ANIMATING:I = 700

.field private final static PROFILE_DRAWING:Z = false

.field final static STATUS_BAR_HEIGHT:I = 25

.field private mAnimatingPeriodStart:J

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

.field private final mCurrentPath:Landroid/graphics/Path;

.field private mDiameterFactor:F

.field private mDrawingProfilingStarted:Z

.field private mHitFactor:F

.field private mInProgressX:F

.field private mInProgressY:F

.field private mInStealthMode:Z

.field private mInputEnabled:Z

.field private final mInvalidate:Landroid/graphics/Rect;

.field private mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mPathPaint:Landroid/graphics/Paint;

.field private mPattern:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;

.field private mPatternDrawLookup:[[Z

.field private mPatternInProgress:Z

.field private mSquareHeight:F

.field private mSquareWidth:F

.field private mTactileFeedbackEnabled:Z

.field private mVibePattern:[J

.field private vibe:Landroid/os/Vibrator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 58
    const/4 v0, 4
    new-array v0, v0, [J
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->DEFAULT_VIBE_PATTERN:[J
    return-void
  :L0
  .array-data 8
    0t 0t 0t 0t 0t 0t 0t 0t
    1t 0t 0t 0t 0t 0t 0t 0t
    40t 0t 0t 0t 0t 0t 0t 0t
    41t 0t 0t 0t 0t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 239
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 240
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 9
  .prologue
    const/4 v3, 3
    const/high16 v2, 0xbf800000
    const/4 v5, 0
    const/4 v4, 1
  .line 243
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 61
    iput-boolean v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mDrawingProfilingStarted:Z
  .line 63
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
  .line 64
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
  .line 77
    new-instance v0, Ljava/util/ArrayList;
    const/16 v1, 9
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
  .line 85
    filled-new-array { v3, v3 }, [I
    move-result-object v0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Z
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
  .line 92
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
  .line 93
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
  .line 97
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Correct:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
  .line 98
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInputEnabled:Z
  .line 99
    iput-boolean v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInStealthMode:Z
  .line 100
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mTactileFeedbackEnabled:Z
  .line 101
    iput-boolean v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
  .line 103
    const/high16 v0, 0x3f000000
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mDiameterFactor:F
  .line 104
    const v0, 1058642330
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mHitFactor:F
  .line 118
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mCurrentPath:Landroid/graphics/Path;
  .line 119
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInvalidate:Landroid/graphics/Rect;
  .line 244
    const-string v0, "vibrator"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->vibe:Landroid/os/Vibrator;
  .line 246
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "lp23_lock_pattern_view_aspect"
    const-string v2, "string"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 248
    if-nez v0, :L2
    const-string v0, "square"
  :L0
  .line 250
    const-string v1, "square"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 251
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAspect:I
  :L1
  .line 260
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setClickable(Z)V
  .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v4 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v4 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    const/16 v1, 128
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 271
    const-string v0, "ip23_btn_code_lock_default"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  .line 272
    const-string v0, "ip23_btn_code_lock_touched"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
  .line 273
    const-string v0, "ip23_indicator_code_lock_point_area_default"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 274
    const-string v0, "ip23_indicator_code_lock_point_area_green"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 275
    const-string v0, "ip23_indicator_code_lock_point_area_red"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 277
    const-string v0, "ip23_indicator_code_lock_drag_direction_green_up"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  .line 278
    const-string v0, "ip23_indicator_code_lock_drag_direction_red_up"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapWidth:I
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapHeight:I
  .line 285
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "config_virtualKeyVibePattern"
    const-string v2, "array"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->loadVibratePattern(I)[J
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mVibePattern:[J
  .line 286
    return-void
  :L2
  .line 248
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L3
  .line 252
    const-string v1, "lock_width"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 253
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAspect:I
    goto/16 :L1
  :L4
  .line 254
    const-string v1, "lock_height"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 255
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAspect:I
    goto/16 :L1
  :L5
  .line 257
    iput v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAspect:I
    goto/16 :L1
.end method

.method private addCellToPattern(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;)V
  .registers 5
  .prologue
  .line 513
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getRow()I
    move-result v1
    aget-object v0, v0, v1
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getColumn()I
    move-result v1
    const/4 v2, 1
    aput-boolean v2, v0, v1
  .line 514
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 515
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    if-eqz v0, :L0
  .line 516
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;->onPatternCellAdded(Ljava/util/List;)V
  :L0
  .line 518
    return-void
.end method

.method private checkForNewHit(FF)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .registers 7
  .prologue
    const/4 v0, 0
  .line 523
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getRowHit(F)I
    move-result v1
  .line 524
    if-gez v1, :L1
  :L0
  .line 535
    return-object v0
  :L1
  .line 527
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getColumnHit(F)I
    move-result v2
  .line 528
    if-ltz v2, :L0
  .line 532
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v1
    aget-boolean v3, v3, v2
    if-nez v3, :L0
  .line 535
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->of(II)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
    move-result-object v0
    goto :L0
.end method

.method private clearPatternDrawLookup()V
  .registers 6
  .prologue
    const/4 v4, 3
    const/4 v1, 0
  .line 413
    move v2, v1
  :L0
    if-ge v2, v4, :L3
    move v0, v1
  :L1
  .line 414
    if-ge v0, v4, :L2
  .line 415
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v2
    aput-boolean v1, v3, v0
  .line 414
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 413
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 418
    return-void
.end method

.method private detectAndAddHit(FF)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .registers 13
  .prologue
    const/4 v0, 0
    const/4 v9, 2
    const/4 v3, -1
    const/4 v2, 1
  .line 474
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->checkForNewHit(FF)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
    move-result-object v5
  .line 475
    if-eqz v5, :L7
  .line 479
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
  .line 480
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L4
  .line 481
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 482
    iget v1, v5, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    iget v4, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    sub-int v6, v1, v4
  .line 483
    iget v1, v5, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    iget v4, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    sub-int v7, v1, v4
  .line 485
    iget v1, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
  .line 486
    iget v4, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
  .line 488
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L1
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-eq v8, v2, :L1
  .line 489
    iget v8, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    if-lez v6, :L8
    move v1, v2
  :L0
    add-int/2addr v1, v8
  :L1
  .line 492
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L10
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    if-eq v6, v2, :L10
  .line 493
    iget v0, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    if-lez v7, :L9
  :L2
    add-int/2addr v0, v2
  :L3
  .line 496
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->of(II)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
    move-result-object v0
  :L4
  .line 499
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
    iget v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    aget-object v1, v1, v2
    iget v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    aget-boolean v1, v1, v2
    if-nez v1, :L5
  .line 501
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->addCellToPattern(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;)V
  :L5
  .line 503
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->addCellToPattern(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;)V
  .line 504
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mTactileFeedbackEnabled:Z
    if-eqz v0, :L6
  .line 505
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->vibe:Landroid/os/Vibrator;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mVibePattern:[J
    invoke-virtual { v0, v1, v3 }, Landroid/os/Vibrator;->vibrate([JI)V
  :L6
    move-object v0, v5
  :L7
  .line 509
    return-object v0
  :L8
    move v1, v3
  .line 489
    goto :L0
  :L9
    move v2, v3
  .line 493
    goto :L2
  :L10
    move v0, v4
    goto :L3
.end method

.method private drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;)V
  .registers 20
  .prologue
  .line 906
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Wrong:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-eq v2, v3, :L2
    const/4 v2, 1
  :L0
  .line 908
    move-object/from16 v0, p5
    iget v3, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
  .line 909
    move-object/from16 v0, p4
    iget v4, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
  .line 910
    move-object/from16 v0, p5
    iget v5, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
  .line 911
    move-object/from16 v0, p4
    iget v6, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
  .line 914
    iget v7, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    float-to-int v7, v7
    iget v8, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapWidth:I
    sub-int/2addr v7, v8
    div-int/lit8 v7, v7, 2
  .line 915
    iget v8, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
    float-to-int v8, v8
    iget v9, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapHeight:I
    sub-int/2addr v8, v9
    div-int/lit8 v8, v8, 2
  .line 920
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  :L1
  .line 921
    new-instance v9, Landroid/graphics/Matrix;
    invoke-direct { v9 }, Landroid/graphics/Matrix;-><init>()V
  .line 922
    iget-object v10, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v10 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v10
  .line 923
    iget-object v11, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v11 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v11
  .line 926
    sub-int/2addr v3, v4
    int-to-double v12, v3
    sub-int v3, v5, v6
    int-to-double v4, v3
    invoke-static { v12, v13, v4, v5 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v4
    double-to-float v3, v4
  .line 928
    float-to-double v4, v3
    invoke-static { v4, v5 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v4
    double-to-float v3, v4
    const/high16 v4, 0x42b40000
    add-float/2addr v3, v4
  .line 931
    int-to-float v4, v7
    add-float v4, v4, p2
    int-to-float v5, v8
    add-float v5, v5, p3
    invoke-virtual { v9, v4, v5 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 932
    int-to-float v4, v10
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
    int-to-float v5, v11
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
    invoke-virtual { v9, v3, v4, v5 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 933
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    sub-int v3, v10, v3
    int-to-float v3, v3
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    const/4 v4, 0
    invoke-virtual { v9, v3, v4 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 934
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v9, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 935
    return-void
  :L2
  .line 906
    const/4 v2, 0
    goto :L0
  :L3
  .line 920
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
    goto :L1
.end method

.method private drawCircle(Landroid/graphics/Canvas;IIZ)V
  .registers 12
  .prologue
    const/high16 v6, 0x40000000
  .line 947
    if-eqz p4, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInStealthMode:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Wrong:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-eq v0, v1, :L2
  :L0
  .line 949
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 950
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  :L1
  .line 968
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapWidth:I
  .line 969
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapHeight:I
  .line 971
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
  .line 972
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
  .line 974
    int-to-float v2, v2
    sub-float v2, v4, v2
    div-float/2addr v2, v6
    float-to-int v2, v2
  .line 975
    int-to-float v3, v3
    sub-float v3, v5, v3
    div-float/2addr v3, v6
    float-to-int v3, v3
  .line 977
    add-int v4, p2, v2
    int-to-float v4, v4
    add-int v5, p3, v3
    int-to-float v5, v5
    iget-object v6, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v4, v5, v6 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 978
    add-int v1, p2, v2
    int-to-float v1, v1
    add-int v2, p3, v3
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 979
    return-void
  :L2
  .line 951
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
    if-eqz v0, :L3
  .line 953
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 954
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
    goto :L1
  :L3
  .line 955
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Wrong:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-ne v0, v1, :L4
  .line 957
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 958
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto :L1
  :L4
  .line 959
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Correct:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-eq v0, v1, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Animate:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-ne v0, v1, :L6
  :L5
  .line 962
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 963
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto :L1
  :L6
  .line 965
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "unknown display mode "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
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
  .line 307
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getContext()Landroid/content/Context;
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
  .line 768
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getCenterYForRow(I)F
  .registers 5
  .prologue
  .line 772
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getColumnHit(F)I
  .registers 8
  .prologue
  .line 565
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
  .line 566
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mHitFactor:F
    mul-float v2, v1, v0
  .line 568
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 569
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 571
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 572
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 576
    return v0
  :L2
  .line 569
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 576
    const/4 v0, -1
    goto :L1
.end method

.method private getRowHit(F)I
  .registers 8
  .prologue
  .line 545
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
  .line 546
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mHitFactor:F
    mul-float v2, v1, v0
  .line 548
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 549
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 551
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 552
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 556
    return v0
  :L2
  .line 549
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 556
    const/4 v0, -1
    goto :L1
.end method

.method private loadVibratePattern(I)[J
  .catch Landroid/content/res/Resources$NotFoundException; { :L0 .. :L1 } :L4
  .registers 8
  .prologue
  .line 289
    const/4 v1, 0
  :L0
  .line 291
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getIntArray(I)[I
  :L1
    move-result-object v0
    move-object v2, v0
  :L2
  .line 295
    if-nez v2, :L5
  .line 296
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->DEFAULT_VIBE_PATTERN:[J
  :L3
  .line 303
    return-object v0
  :L4
  .line 292
    move-exception v0
  .line 293
    const-string v2, "LockPatternView23"
    const-string v3, "Vibrate pattern missing, using default"
    invoke-static { v2, v3, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    move-object v2, v1
    goto :L2
  :L5
  .line 299
    array-length v0, v2
    new-array v1, v0, [J
  .line 300
    const/4 v0, 0
  :L6
    array-length v3, v2
    if-ge v0, v3, :L7
  .line 301
    aget v3, v2, v0
    int-to-long v4, v3
    aput-wide v4, v1, v0
  .line 300
    add-int/lit8 v0, v0, 1
    goto :L6
  :L7
    move-object v0, v1
  .line 303
    goto :L3
.end method

.method private resetPattern()V
  .registers 2
  .prologue
  .line 403
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 404
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPatternDrawLookup()V
  .line 405
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Correct:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
  .line 406
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate()V
  .line 407
    return-void
.end method

.method public clearPattern()V
  .registers 1
  .prologue
  .line 396
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->resetPattern()V
  .line 397
    return-void
.end method

.method public disableInput()V
  .registers 2
  .prologue
  .line 425
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInputEnabled:Z
  .line 426
    return-void
.end method

.method public enableInput()V
  .registers 2
  .prologue
  .line 432
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInputEnabled:Z
  .line 433
    return-void
.end method

.method public isInStealthMode()Z
  .registers 2
  .prologue
  .line 314
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInStealthMode:Z
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 321
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mTactileFeedbackEnabled:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 19
  .prologue
  .line 777
    move-object/from16 v0, p0
    iget-object v10, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
  .line 778
    invoke-virtual { v10 }, Ljava/util/ArrayList;->size()I
    move-result v11
  .line 779
    move-object/from16 v0, p0
    iget-object v12, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
  .line 781
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Animate:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-ne v2, v3, :L4
  .line 786
    add-int/lit8 v2, v11, 1
    mul-int/lit16 v2, v2, 700
  .line 787
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v4
    move-object/from16 v0, p0
    iget-wide v6, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAnimatingPeriodStart:J
    sub-long/2addr v4, v6
    long-to-int v3, v4
    rem-int v4, v3, v2
  .line 789
    div-int/lit16 v5, v4, 700
  .line 791
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPatternDrawLookup()V
  .line 792
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v5, :L1
  .line 793
    invoke-virtual { v10, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 794
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getRow()I
    move-result v6
    aget-object v6, v12, v6
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getColumn()I
    move-result v2
    const/4 v7, 1
    aput-boolean v7, v6, v2
  .line 792
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L0
  :L1
  .line 799
    if-lez v5, :L14
    if-ge v5, v11, :L14
    const/4 v2, 1
  :L2
  .line 802
    if-eqz v2, :L3
  .line 803
    rem-int/lit16 v2, v4, 700
    int-to-float v2, v2
    const/high16 v3, 0x442f0000
    div-float v3, v2, v3
  .line 807
    add-int/lit8 v2, v5, -1
    invoke-virtual { v10, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 808
    iget v4, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v4
  .line 809
    iget v2, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v6
  .line 811
    invoke-virtual { v10, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 812
    iget v5, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
  .line 813
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v5
    sub-float/2addr v5, v4
    mul-float/2addr v5, v3
  .line 814
    iget v2, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
  .line 815
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v2
    sub-float/2addr v2, v6
    mul-float/2addr v2, v3
  .line 816
    add-float v3, v4, v5
    move-object/from16 v0, p0
    iput v3, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
  .line 817
    add-float/2addr v2, v6
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
  :L3
  .line 820
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate()V
  :L4
  .line 823
    move-object/from16 v0, p0
    iget v13, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
  .line 824
    move-object/from16 v0, p0
    iget v14, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
  .line 826
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mDiameterFactor:F
    mul-float/2addr v2, v13
    const/high16 v3, 0x3f000000
    mul-float/2addr v2, v3
  .line 827
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v3, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 829
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mCurrentPath:Landroid/graphics/Path;
  .line 830
    invoke-virtual { v6 }, Landroid/graphics/Path;->rewind()V
  .line 836
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInStealthMode:Z
    if-eqz v2, :L5
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Wrong:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-ne v2, v3, :L15
  :L5
    const/4 v2, 1
    move v5, v2
  :L6
  .line 837
    if-eqz v5, :L11
  .line 838
    const/4 v4, 0
  .line 839
    const/4 v2, 0
    move v3, v2
  :L7
    if-ge v3, v11, :L8
  .line 840
    invoke-virtual { v10, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 845
    iget v7, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    aget-object v7, v12, v7
    iget v8, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    aget-boolean v7, v7, v8
    if-nez v7, :L16
  :L8
  .line 860
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
    if-nez v2, :L9
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Animate:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-ne v2, v3, :L10
  :L9
    if-eqz v4, :L10
  .line 862
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
    invoke-virtual { v6, v2, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  :L10
  .line 864
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPathPaint:Landroid/graphics/Paint;
    move-object/from16 v0, p1
    invoke-virtual { v0, v6, v2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L11
  .line 868
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingTop()I
    move-result v15
  .line 869
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingLeft()I
    move-result v16
  .line 871
    const/4 v2, 0
    move v3, v2
  :L12
    const/4 v2, 3
    if-ge v3, v2, :L20
  .line 872
    int-to-float v2, v15
    int-to-float v4, v3
    mul-float/2addr v4, v14
    add-float/2addr v4, v2
  .line 874
    const/4 v2, 0
  :L13
    const/4 v6, 3
    if-ge v2, v6, :L19
  .line 875
    move/from16 v0, v16
    int-to-float v6, v0
    int-to-float v7, v2
    mul-float/2addr v7, v13
    add-float/2addr v6, v7
  .line 876
    float-to-int v6, v6
    float-to-int v7, v4
    aget-object v8, v12, v3
    aget-boolean v8, v8, v2
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v6, v7, v8 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->drawCircle(Landroid/graphics/Canvas;IIZ)V
  .line 874
    add-int/lit8 v2, v2, 1
    goto :L13
  :L14
  .line 799
    const/4 v2, 0
    goto/16 :L2
  :L15
  .line 836
    const/4 v2, 0
    move v5, v2
    goto :L6
  :L16
  .line 848
    const/4 v4, 1
  .line 850
    iget v7, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v7
  .line 851
    iget v2, v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v2
  .line 852
    if-nez v3, :L18
  .line 853
    invoke-virtual { v6, v7, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  :L17
  .line 839
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L7
  :L18
  .line 855
    invoke-virtual { v6, v7, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L17
  :L19
  .line 871
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L12
  :L20
  .line 882
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2 }, Landroid/graphics/Paint;->getFlags()I
    move-result v2
    and-int/lit8 v2, v2, 2
    if-eqz v2, :L24
    const/4 v2, 1
    move v8, v2
  :L21
  .line 883
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 884
    if-eqz v5, :L23
  .line 885
    const/4 v2, 0
    move v9, v2
  :L22
    add-int/lit8 v2, v11, -1
    if-ge v9, v2, :L23
  .line 886
    invoke-virtual { v10, v9 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 887
    add-int/lit8 v2, v9, 1
    invoke-virtual { v10, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 892
    iget v2, v7, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    aget-object v2, v12, v2
    iget v3, v7, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    aget-boolean v2, v2, v3
    if-nez v2, :L25
  :L23
  .line 902
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v8 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 903
    return-void
  :L24
  .line 882
    const/4 v2, 0
    move v8, v2
    goto :L21
  :L25
  .line 896
    move/from16 v0, v16
    int-to-float v2, v0
    iget v3, v6, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    int-to-float v3, v3
    mul-float/2addr v3, v13
    add-float v4, v2, v3
  .line 897
    int-to-float v2, v15
    iget v3, v6, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    int-to-float v3, v3
    mul-float/2addr v3, v14
    add-float v5, v2, v3
    move-object/from16 v2, p0
    move-object/from16 v3, p1
  .line 899
    invoke-direct/range { v2 .. v7 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;)V
  .line 885
    add-int/lit8 v2, v9, 1
    move v9, v2
    goto :L22
.end method

.method protected onMeasure(II)V
  .registers 6
  .prologue
  .line 446
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 447
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 450
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAspect:I
    packed-switch v2, :L4
    move v2, v1
  :L0
  .line 463
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setMeasuredDimension(II)V
  .line 464
    return-void
  :L1
  .line 452
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v0, v1
    move v2, v1
  .line 453
    goto :L0
  :L2
  .line 456
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    move v2, v1
  .line 457
    goto :L0
  :L3
  .line 459
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v2, v1
  .line 460
    goto :L0
  .line 450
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
  .line 437
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingLeft()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 438
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
  .line 440
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingTop()I
    move-result v0
    sub-int v0, p2, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
  .line 441
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
  .line 442
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 17
  .prologue
  .line 581
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInputEnabled:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->isEnabled()Z
    move-result v0
    if-nez v0, :L2
  :L0
  .line 582
    const/4 v0, 0
  :L1
  .line 764
    return v0
  :L2
  .line 585
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
  .line 586
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 588
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L29
  .line 764
    const/4 v0, 0
    goto :L1
  :L3
  .line 590
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->resetPattern()V
  .line 591
    invoke-direct { p0, v3, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->detectAndAddHit(FF)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
    move-result-object v0
  .line 592
    if-eqz v0, :L6
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    if-eqz v2, :L6
  .line 593
    const/4 v2, 1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
  .line 594
    sget-object v2, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Correct:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
  .line 595
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    invoke-interface { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;->onPatternStart()V
  :L4
  .line 600
    if-eqz v0, :L5
  .line 601
    iget v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v2
  .line 602
    iget v0, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v0
  .line 604
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
  .line 605
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
  .line 607
    sub-float v6, v2, v4
    float-to-int v6, v6
    sub-float v7, v0, v5
    float-to-int v7, v7
    add-float/2addr v2, v4
    float-to-int v2, v2
    add-float/2addr v0, v5
    float-to-int v0, v0
    invoke-virtual { p0, v6, v7, v2, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate(IIII)V
  :L5
  .line 610
    iput v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
  .line 611
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
  .line 617
    const/4 v0, 1
    goto :L1
  :L6
  .line 596
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    if-eqz v2, :L4
  .line 597
    const/4 v2, 0
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
  .line 598
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    invoke-interface { v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;->onPatternCleared()V
    goto :L4
  :L7
  .line 620
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L8
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    if-eqz v0, :L8
  .line 621
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;->onPatternDetected(Ljava/util/List;)V
  .line 623
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate()V
  :L8
  .line 630
    const/4 v0, 1
    goto :L1
  :L9
  .line 632
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v9
  .line 633
    invoke-direct { p0, v3, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->detectAndAddHit(FF)Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
    move-result-object v10
  .line 634
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v11
  .line 635
    if-eqz v10, :L10
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    if-eqz v0, :L10
    const/4 v0, 1
    if-ne v11, v0, :L10
  .line 636
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
  .line 637
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;->onPatternStart()V
  :L10
  .line 641
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
    sub-float v0, v3, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 642
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
    sub-float v2, v1, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 643
    add-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    const v4, 1008981770
    mul-float/2addr v2, v4
    cmpl-float v0, v0, v2
    if-lez v0, :L18
  .line 644
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
  .line 645
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
  .line 647
    iput v3, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
  .line 648
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
  .line 650
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
    if-eqz v0, :L26
    if-lez v11, :L26
  .line 651
    iget-object v12, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
  .line 652
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mDiameterFactor:F
    mul-float/2addr v0, v2
    const/high16 v2, 0x3f000000
    mul-float v13, v0, v2
  .line 654
    add-int/lit8 v0, v11, -1
    invoke-virtual { v12, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 656
    iget v2, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v6
  .line 657
    iget v0, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v2
  .line 664
    iget-object v14, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInvalidate:Landroid/graphics/Rect;
  .line 666
    cmpg-float v0, v6, v3
    if-gez v0, :L19
    move v7, v3
    move v8, v6
  :L11
  .line 674
    cmpg-float v0, v2, v1
    if-gez v0, :L20
    move v0, v1
    move v3, v2
  :L12
  .line 683
    sub-float v1, v8, v13
    float-to-int v1, v1
    sub-float/2addr v3, v13
    float-to-int v3, v3
    add-float/2addr v7, v13
    float-to-int v7, v7
    add-float/2addr v0, v13
    float-to-int v0, v0
    invoke-virtual { v14, v1, v3, v7, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 686
    cmpg-float v0, v6, v5
    if-gez v0, :L21
    move v3, v5
    move v7, v6
  :L13
  .line 694
    cmpg-float v0, v2, v4
    if-gez v0, :L22
    move v0, v4
    move v1, v2
  :L14
  .line 703
    sub-float v2, v7, v13
    float-to-int v2, v2
    sub-float/2addr v1, v13
    float-to-int v1, v1
    add-float/2addr v3, v13
    float-to-int v3, v3
    add-float/2addr v0, v13
    float-to-int v0, v0
    invoke-virtual { v14, v2, v1, v3, v0 }, Landroid/graphics/Rect;->union(IIII)V
  .line 707
    if-eqz v10, :L17
  .line 708
    iget v0, v10, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v4
  .line 709
    iget v0, v10, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v2
  .line 711
    const/4 v0, 2
    if-lt v11, v0, :L25
  .line 713
    add-int/lit8 v0, v11, -1
    sub-int v1, v11, v9
    sub-int/2addr v0, v1
    invoke-virtual { v12, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 714
    iget v1, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->column:I
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v5
  .line 715
    iget v0, v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v1
  .line 717
    cmpg-float v0, v4, v5
    if-gez v0, :L23
    move v3, v5
    move v6, v4
  :L15
  .line 725
    cmpg-float v0, v2, v1
    if-gez v0, :L24
    move v0, v1
    move v5, v2
  :L16
  .line 737
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
  .line 738
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mSquareHeight:F
    const/high16 v4, 0x40000000
    div-float/2addr v2, v4
  .line 740
    sub-float v4, v6, v1
    float-to-int v4, v4
    sub-float/2addr v5, v2
    float-to-int v5, v5
    add-float/2addr v1, v3
    float-to-int v1, v1
    add-float/2addr v0, v2
    float-to-int v0, v0
    invoke-virtual { v14, v4, v5, v1, v0 }, Landroid/graphics/Rect;->set(IIII)V
  :L17
  .line 745
    invoke-virtual { p0, v14 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate(Landroid/graphics/Rect;)V
  :L18
  .line 750
    const/4 v0, 1
    goto/16 :L1
  :L19
    move v7, v6
    move v8, v3
  .line 671
    goto :L11
  :L20
    move v0, v2
    move v3, v1
  .line 679
    goto :L12
  :L21
    move v3, v6
    move v7, v5
  .line 691
    goto :L13
  :L22
    move v0, v2
    move v1, v4
  .line 699
    goto :L14
  :L23
    move v3, v4
    move v6, v5
  .line 722
    goto :L15
  :L24
    move v0, v2
    move v5, v1
  .line 730
    goto :L16
  :L25
    move v0, v2
    move v3, v4
    move v5, v2
    move v6, v4
  .line 734
    goto :L16
  :L26
  .line 747
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate()V
    goto :L18
  :L27
  .line 752
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->resetPattern()V
  .line 753
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    if-eqz v0, :L28
  .line 754
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternInProgress:Z
  .line 755
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;->onPatternCleared()V
  :L28
  .line 762
    const/4 v0, 1
    goto/16 :L1
  .line 588
  :L29
  .packed-switch 0
    :L3
    :L7
    :L9
    :L27
  .end packed-switch
.end method

.method public setDisplayMode(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;)V
  .registers 4
  .prologue
  .line 377
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDisplayMode:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
  .line 378
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;->Animate:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;
    if-ne p1, v0, :L1
  .line 379
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
  .line 380
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "you must have a pattern to animate if you want to set the display mode to animate"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 383
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mAnimatingPeriodStart:J
  .line 384
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 385
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getColumn()I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterXForColumn(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressX:F
  .line 386
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getRow()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->getCenterYForRow(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInProgressY:F
  .line 387
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPatternDrawLookup()V
  :L1
  .line 389
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->invalidate()V
  .line 390
    return-void
.end method

.method public setInStealthMode(Z)V
  .registers 2
  .prologue
  .line 331
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mInStealthMode:Z
  .line 332
    return-void
.end method

.method public setOnPatternListener(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;)V
  .registers 2
  .prologue
  .line 350
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mOnPatternListener:Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$OnPatternListener;
  .line 351
    return-void
.end method

.method public setPattern(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 362
    invoke-direct { p0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->clearPatternDrawLookup()V
  .line 363
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;
  .line 364
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mPatternDrawLookup:[[Z
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getRow()I
    move-result v3
    aget-object v2, v2, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$Cell;->getColumn()I
    move-result v0
    const/4 v3, 1
    aput-boolean v3, v2, v0
    goto :L0
  :L1
  .line 367
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->setDisplayMode(Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23$DisplayMode;)V
  .line 368
    return-void
.end method

.method public setTactileFeedbackEnabled(Z)V
  .registers 2
  .prologue
  .line 341
    iput-boolean p1, p0, Lcom/techno/technoui/themes/gingerbread/lockscreen/LockPatternView23;->mTactileFeedbackEnabled:Z
  .line 342
    return-void
.end method
