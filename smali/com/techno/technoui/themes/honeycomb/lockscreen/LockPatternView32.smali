.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
.super Landroid/view/View;
.source "LockPatternView32.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;,
    Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;,
    Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  }
.end annotation

.field private final static ASPECT_LOCK_HEIGHT:I = 2

.field private final static ASPECT_LOCK_WIDTH:I = 1

.field private final static ASPECT_SQUARE:I = 0

.field private final static DEFAULT_VIBE_PATTERN:[J

.field private final static MILLIS_PER_CIRCLE_ANIMATING:I = 700

.field private final static PROFILE_DRAWING:Z = false

.field final static STATUS_BAR_HEIGHT:I = 25

.field private final static TAG:Ljava/lang/String; = "LockPatternView32"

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

.field private final mCurrentPath:Landroid/graphics/Path;

.field private mDiameterFactor:F

.field private mDrawingProfilingStarted:Z

.field private mHitFactor:F

.field private mInProgressX:F

.field private mInProgressY:F

.field private mInStealthMode:Z

.field private mInputEnabled:Z

.field private final mInvalidate:Landroid/graphics/Rect;

.field private mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mPathPaint:Landroid/graphics/Paint;

.field private mPattern:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;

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
  .line 59
    const/4 v0, 4
    new-array v0, v0, [J
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->DEFAULT_VIBE_PATTERN:[J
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
  .line 241
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 242
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 9
  .prologue
    const/4 v3, 3
    const/high16 v2, 0xbf800000
    const/4 v5, 0
    const/4 v4, 1
  .line 245
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 62
    iput-boolean v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mDrawingProfilingStarted:Z
  .line 64
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
  .line 65
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
  .line 78
    new-instance v0, Ljava/util/ArrayList;
    const/16 v1, 9
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
  .line 86
    filled-new-array { v3, v3 }, [I
    move-result-object v0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Z
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
  .line 93
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
  .line 94
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
  .line 98
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Correct:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
  .line 99
    iput-boolean v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInputEnabled:Z
  .line 100
    iput-boolean v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInStealthMode:Z
  .line 101
    iput-boolean v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mTactileFeedbackEnabled:Z
  .line 102
    iput-boolean v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
  .line 104
    const/high16 v0, 0x3f000000
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mDiameterFactor:F
  .line 105
    const v0, 1058642330
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mHitFactor:F
  .line 119
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mCurrentPath:Landroid/graphics/Path;
  .line 120
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInvalidate:Landroid/graphics/Rect;
  .line 131
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mArrowMatrix:Landroid/graphics/Matrix;
  .line 246
    const-string v0, "vibrator"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->vibe:Landroid/os/Vibrator;
  .line 248
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "lp32_lock_pattern_view_aspect"
    const-string v2, "string"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 250
    if-nez v0, :L2
    const-string v0, "square"
  :L0
  .line 252
    const-string v1, "square"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 253
    iput v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAspect:I
  :L1
  .line 262
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setClickable(Z)V
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v4 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v4 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    const/16 v1, 128
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
  .line 270
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 273
    const-string v0, "ip32_btn_code_lock_default"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  .line 274
    const-string v0, "ip32_btn_code_lock_touched"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
  .line 275
    const-string v0, "ip32_indicator_code_lock_point_area_default"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 276
    const-string v0, "ip32_indicator_code_lock_point_area_green"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 277
    const-string v0, "ip32_indicator_code_lock_point_area_red"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 279
    const-string v0, "ip32_indicator_code_lock_drag_direction_green_up"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  .line 280
    const-string v0, "ip32_indicator_code_lock_drag_direction_red_up"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapWidth:I
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapHeight:I
  .line 287
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "config_virtualKeyVibePattern"
    const-string v2, "array"
    const-string v3, "android"
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->loadVibratePattern(I)[J
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mVibePattern:[J
  .line 288
    return-void
  :L2
  .line 250
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto/16 :L0
  :L3
  .line 254
    const-string v1, "lock_width"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 255
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAspect:I
    goto/16 :L1
  :L4
  .line 256
    const-string v1, "lock_height"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 257
    const/4 v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAspect:I
    goto/16 :L1
  :L5
  .line 259
    iput v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAspect:I
    goto/16 :L1
.end method

.method private addCellToPattern(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;)V
  .registers 5
  .prologue
  .line 537
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getRow()I
    move-result v1
    aget-object v0, v0, v1
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getColumn()I
    move-result v1
    const/4 v2, 1
    aput-boolean v2, v0, v1
  .line 538
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 539
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    if-eqz v0, :L0
  .line 540
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;->onPatternCellAdded(Ljava/util/List;)V
  :L0
  .line 542
    return-void
.end method

.method private checkForNewHit(FF)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .registers 7
  .prologue
    const/4 v0, 0
  .line 547
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getRowHit(F)I
    move-result v1
  .line 548
    if-gez v1, :L1
  :L0
  .line 559
    return-object v0
  :L1
  .line 551
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getColumnHit(F)I
    move-result v2
  .line 552
    if-ltz v2, :L0
  .line 556
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v1
    aget-boolean v3, v3, v2
    if-nez v3, :L0
  .line 559
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->of(II)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    move-result-object v0
    goto :L0
.end method

.method private clearPatternDrawLookup()V
  .registers 6
  .prologue
    const/4 v4, 3
    const/4 v1, 0
  .line 415
    move v2, v1
  :L0
    if-ge v2, v4, :L3
    move v0, v1
  :L1
  .line 416
    if-ge v0, v4, :L2
  .line 417
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v2
    aput-boolean v1, v3, v0
  .line 416
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 415
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 420
    return-void
.end method

.method private detectAndAddHit(FF)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .registers 13
  .prologue
    const/4 v0, 0
    const/4 v9, 2
    const/4 v3, -1
    const/4 v2, 1
  .line 498
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->checkForNewHit(FF)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    move-result-object v5
  .line 499
    if-eqz v5, :L7
  .line 503
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
  .line 504
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L4
  .line 505
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 506
    iget v1, v5, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    sub-int v6, v1, v4
  .line 507
    iget v1, v5, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    sub-int v7, v1, v4
  .line 509
    iget v1, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
  .line 510
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
  .line 512
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L1
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-eq v8, v2, :L1
  .line 513
    iget v8, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    if-lez v6, :L8
    move v1, v2
  :L0
    add-int/2addr v1, v8
  :L1
  .line 516
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L10
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    if-eq v6, v2, :L10
  .line 517
    iget v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    if-lez v7, :L9
  :L2
    add-int/2addr v0, v2
  :L3
  .line 520
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->of(II)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    move-result-object v0
  :L4
  .line 523
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    aget-object v1, v1, v2
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    aget-boolean v1, v1, v2
    if-nez v1, :L5
  .line 525
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->addCellToPattern(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;)V
  :L5
  .line 527
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->addCellToPattern(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;)V
  .line 528
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mTactileFeedbackEnabled:Z
    if-eqz v0, :L6
  .line 529
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->vibe:Landroid/os/Vibrator;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mVibePattern:[J
    invoke-virtual { v0, v1, v3 }, Landroid/os/Vibrator;->vibrate([JI)V
  :L6
    move-object v0, v5
  :L7
  .line 533
    return-object v0
  :L8
    move v1, v3
  .line 513
    goto :L0
  :L9
    move v2, v3
  .line 517
    goto :L2
  :L10
    move v0, v4
    goto :L3
.end method

.method private drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;)V
  .registers 20
  .prologue
  .line 930
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Wrong:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-eq v2, v3, :L2
    const/4 v2, 1
  :L0
  .line 932
    move-object/from16 v0, p5
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
  .line 933
    move-object/from16 v0, p4
    iget v4, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
  .line 934
    move-object/from16 v0, p5
    iget v5, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
  .line 935
    move-object/from16 v0, p4
    iget v6, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
  .line 938
    iget v7, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    float-to-int v7, v7
    iget v8, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapWidth:I
    sub-int/2addr v7, v8
    div-int/lit8 v7, v7, 2
  .line 939
    iget v8, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
    float-to-int v8, v8
    iget v9, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapHeight:I
    sub-int/2addr v8, v9
    div-int/lit8 v8, v8, 2
  .line 944
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  :L1
  .line 945
    iget-object v9, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v9 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v9
  .line 946
    iget-object v10, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v10 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v10
  .line 949
    sub-int/2addr v3, v4
    int-to-double v12, v3
    sub-int v3, v5, v6
    int-to-double v4, v3
    invoke-static { v12, v13, v4, v5 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v4
    double-to-float v3, v4
  .line 951
    float-to-double v4, v3
    invoke-static { v4, v5 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v4
    double-to-float v3, v4
    const/high16 v4, 0x42b40000
    add-float/2addr v3, v4
  .line 954
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v5, v7
    add-float v5, v5, p2
    int-to-float v6, v8
    add-float v6, v6, p3
    invoke-virtual { v4, v5, v6 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 955
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v5, v9
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
    int-to-float v6, v10
    const/high16 v7, 0x40000000
    div-float/2addr v6, v7
    invoke-virtual { v4, v3, v5, v6 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 956
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    sub-int v4, v9, v4
    int-to-float v4, v4
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
    const/4 v5, 0
    invoke-virtual { v3, v4, v5 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 957
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mArrowMatrix:Landroid/graphics/Matrix;
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v3, v4 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 958
    return-void
  :L2
  .line 930
    const/4 v2, 0
    goto :L0
  :L3
  .line 944
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
    goto :L1
.end method

.method private drawCircle(Landroid/graphics/Canvas;IIZ)V
  .registers 12
  .prologue
    const/high16 v6, 0x40000000
  .line 970
    if-eqz p4, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInStealthMode:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Wrong:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-eq v0, v1, :L2
  :L0
  .line 972
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 973
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  :L1
  .line 991
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapWidth:I
  .line 992
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapHeight:I
  .line 994
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
  .line 995
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
  .line 997
    int-to-float v2, v2
    sub-float v2, v4, v2
    div-float/2addr v2, v6
    float-to-int v2, v2
  .line 998
    int-to-float v3, v3
    sub-float v3, v5, v3
    div-float/2addr v3, v6
    float-to-int v3, v3
  .line 1000
    add-int v4, p2, v2
    int-to-float v4, v4
    add-int v5, p3, v3
    int-to-float v5, v5
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v4, v5, v6 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 1001
    add-int v1, p2, v2
    int-to-float v1, v1
    add-int v2, p3, v3
    int-to-float v2, v2
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 1002
    return-void
  :L2
  .line 974
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
    if-eqz v0, :L3
  .line 976
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 977
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
    goto :L1
  :L3
  .line 978
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Wrong:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-ne v0, v1, :L4
  .line 980
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 981
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto :L1
  :L4
  .line 982
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Correct:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-eq v0, v1, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Animate:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-ne v0, v1, :L6
  :L5
  .line 985
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 986
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto :L1
  :L6
  .line 988
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "unknown display mode "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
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
  .line 309
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getContext()Landroid/content/Context;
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
  .line 792
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getCenterYForRow(I)F
  .registers 5
  .prologue
  .line 796
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getColumnHit(F)I
  .registers 8
  .prologue
  .line 589
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
  .line 590
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mHitFactor:F
    mul-float v2, v1, v0
  .line 592
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 593
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 595
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 596
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 600
    return v0
  :L2
  .line 593
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 600
    const/4 v0, -1
    goto :L1
.end method

.method private getRowHit(F)I
  .registers 8
  .prologue
  .line 569
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
  .line 570
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mHitFactor:F
    mul-float v2, v1, v0
  .line 572
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 573
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 575
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 576
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 580
    return v0
  :L2
  .line 573
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 580
    const/4 v0, -1
    goto :L1
.end method

.method private loadVibratePattern(I)[J
  .catch Landroid/content/res/Resources$NotFoundException; { :L0 .. :L1 } :L4
  .registers 8
  .prologue
  .line 291
    const/4 v1, 0
  :L0
  .line 293
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getIntArray(I)[I
  :L1
    move-result-object v0
    move-object v2, v0
  :L2
  .line 297
    if-nez v2, :L5
  .line 298
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->DEFAULT_VIBE_PATTERN:[J
  :L3
  .line 305
    return-object v0
  :L4
  .line 294
    move-exception v0
  .line 295
    const-string v2, "LockPatternView32"
    const-string v3, "Vibrate pattern missing, using default"
    invoke-static { v2, v3, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    move-object v2, v1
    goto :L2
  :L5
  .line 301
    array-length v0, v2
    new-array v1, v0, [J
  .line 302
    const/4 v0, 0
  :L6
    array-length v3, v2
    if-ge v0, v3, :L7
  .line 303
    aget v3, v2, v0
    int-to-long v4, v3
    aput-wide v4, v1, v0
  .line 302
    add-int/lit8 v0, v0, 1
    goto :L6
  :L7
    move-object v0, v1
  .line 305
    goto :L3
.end method

.method private resetPattern()V
  .registers 2
  .prologue
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 406
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPatternDrawLookup()V
  .line 407
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Correct:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
  .line 408
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate()V
  .line 409
    return-void
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 448
  .line 449
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 450
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 461
    return p2
  :L1
  .line 455
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    goto :L0
  .line 450
  :L2
  .sparse-switch
    -2147483648 -> :L1
    0 -> :L0
  .end sparse-switch
.end method

.method public clearPattern()V
  .registers 1
  .prologue
  .line 398
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->resetPattern()V
  .line 399
    return-void
.end method

.method public disableInput()V
  .registers 2
  .prologue
  .line 427
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInputEnabled:Z
  .line 428
    return-void
.end method

.method public enableInput()V
  .registers 2
  .prologue
  .line 434
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInputEnabled:Z
  .line 435
    return-void
.end method

.method public isInStealthMode()Z
  .registers 2
  .prologue
  .line 316
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInStealthMode:Z
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 323
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mTactileFeedbackEnabled:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 19
  .prologue
  .line 801
    move-object/from16 v0, p0
    iget-object v10, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
  .line 802
    invoke-virtual { v10 }, Ljava/util/ArrayList;->size()I
    move-result v11
  .line 803
    move-object/from16 v0, p0
    iget-object v12, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
  .line 805
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Animate:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-ne v2, v3, :L4
  .line 810
    add-int/lit8 v2, v11, 1
    mul-int/lit16 v2, v2, 700
  .line 811
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v4
    move-object/from16 v0, p0
    iget-wide v6, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAnimatingPeriodStart:J
    sub-long/2addr v4, v6
    long-to-int v3, v4
    rem-int v4, v3, v2
  .line 813
    div-int/lit16 v5, v4, 700
  .line 815
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPatternDrawLookup()V
  .line 816
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v5, :L1
  .line 817
    invoke-virtual { v10, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 818
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getRow()I
    move-result v6
    aget-object v6, v12, v6
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getColumn()I
    move-result v2
    const/4 v7, 1
    aput-boolean v7, v6, v2
  .line 816
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L0
  :L1
  .line 823
    if-lez v5, :L14
    if-ge v5, v11, :L14
    const/4 v2, 1
  :L2
  .line 826
    if-eqz v2, :L3
  .line 827
    rem-int/lit16 v2, v4, 700
    int-to-float v2, v2
    const/high16 v3, 0x442f0000
    div-float v3, v2, v3
  .line 831
    add-int/lit8 v2, v5, -1
    invoke-virtual { v10, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 832
    iget v4, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v4
  .line 833
    iget v2, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v6
  .line 835
    invoke-virtual { v10, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 836
    iget v5, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
  .line 837
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v5
    sub-float/2addr v5, v4
    mul-float/2addr v5, v3
  .line 838
    iget v2, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
  .line 839
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v2
    sub-float/2addr v2, v6
    mul-float/2addr v2, v3
  .line 840
    add-float v3, v4, v5
    move-object/from16 v0, p0
    iput v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
  .line 841
    add-float/2addr v2, v6
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
  :L3
  .line 844
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate()V
  :L4
  .line 847
    move-object/from16 v0, p0
    iget v13, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
  .line 848
    move-object/from16 v0, p0
    iget v14, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
  .line 850
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mDiameterFactor:F
    mul-float/2addr v2, v13
    const/high16 v3, 0x3f000000
    mul-float/2addr v2, v3
  .line 851
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v3, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 853
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mCurrentPath:Landroid/graphics/Path;
  .line 854
    invoke-virtual { v6 }, Landroid/graphics/Path;->rewind()V
  .line 860
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInStealthMode:Z
    if-eqz v2, :L5
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Wrong:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-ne v2, v3, :L15
  :L5
    const/4 v2, 1
    move v5, v2
  :L6
  .line 861
    if-eqz v5, :L11
  .line 862
    const/4 v4, 0
  .line 863
    const/4 v2, 0
    move v3, v2
  :L7
    if-ge v3, v11, :L8
  .line 864
    invoke-virtual { v10, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 869
    iget v7, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    aget-object v7, v12, v7
    iget v8, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    aget-boolean v7, v7, v8
    if-nez v7, :L16
  :L8
  .line 884
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
    if-nez v2, :L9
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Animate:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-ne v2, v3, :L10
  :L9
    if-eqz v4, :L10
  .line 886
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
    invoke-virtual { v6, v2, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  :L10
  .line 888
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPathPaint:Landroid/graphics/Paint;
    move-object/from16 v0, p1
    invoke-virtual { v0, v6, v2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L11
  .line 892
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingTop()I
    move-result v15
  .line 893
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingLeft()I
    move-result v16
  .line 895
    const/4 v2, 0
    move v3, v2
  :L12
    const/4 v2, 3
    if-ge v3, v2, :L20
  .line 896
    int-to-float v2, v15
    int-to-float v4, v3
    mul-float/2addr v4, v14
    add-float/2addr v4, v2
  .line 898
    const/4 v2, 0
  :L13
    const/4 v6, 3
    if-ge v2, v6, :L19
  .line 899
    move/from16 v0, v16
    int-to-float v6, v0
    int-to-float v7, v2
    mul-float/2addr v7, v13
    add-float/2addr v6, v7
  .line 900
    float-to-int v6, v6
    float-to-int v7, v4
    aget-object v8, v12, v3
    aget-boolean v8, v8, v2
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v6, v7, v8 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->drawCircle(Landroid/graphics/Canvas;IIZ)V
  .line 898
    add-int/lit8 v2, v2, 1
    goto :L13
  :L14
  .line 823
    const/4 v2, 0
    goto/16 :L2
  :L15
  .line 860
    const/4 v2, 0
    move v5, v2
    goto :L6
  :L16
  .line 872
    const/4 v4, 1
  .line 874
    iget v7, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v7 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v7
  .line 875
    iget v2, v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v2
  .line 876
    if-nez v3, :L18
  .line 877
    invoke-virtual { v6, v7, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  :L17
  .line 863
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L7
  :L18
  .line 879
    invoke-virtual { v6, v7, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L17
  :L19
  .line 895
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L12
  :L20
  .line 906
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2 }, Landroid/graphics/Paint;->getFlags()I
    move-result v2
    and-int/lit8 v2, v2, 2
    if-eqz v2, :L24
    const/4 v2, 1
    move v8, v2
  :L21
  .line 907
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 908
    if-eqz v5, :L23
  .line 909
    const/4 v2, 0
    move v9, v2
  :L22
    add-int/lit8 v2, v11, -1
    if-ge v9, v2, :L23
  .line 910
    invoke-virtual { v10, v9 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 911
    add-int/lit8 v2, v9, 1
    invoke-virtual { v10, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 916
    iget v2, v7, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    aget-object v2, v12, v2
    iget v3, v7, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    aget-boolean v2, v2, v3
    if-nez v2, :L25
  :L23
  .line 926
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v8 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 927
    return-void
  :L24
  .line 906
    const/4 v2, 0
    move v8, v2
    goto :L21
  :L25
  .line 920
    move/from16 v0, v16
    int-to-float v2, v0
    iget v3, v6, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    int-to-float v3, v3
    mul-float/2addr v3, v13
    add-float v4, v2, v3
  .line 921
    int-to-float v2, v15
    iget v3, v6, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    int-to-float v3, v3
    mul-float/2addr v3, v14
    add-float v5, v2, v3
    move-object/from16 v2, p0
    move-object/from16 v3, p1
  .line 923
    invoke-direct/range { v2 .. v7 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;)V
  .line 909
    add-int/lit8 v2, v9, 1
    move v9, v2
    goto :L22
.end method

.method protected onMeasure(II)V
  .registers 8
  .prologue
  .line 466
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    mul-int/lit8 v0, v0, 3
  .line 467
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    mul-int/lit8 v1, v1, 3
  .line 468
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->resolveMeasured(II)I
    move-result v3
  .line 469
    invoke-direct { p0, p2, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->resolveMeasured(II)I
    move-result v1
  .line 471
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v2
  .line 472
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 473
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAspect:I
    packed-switch v4, :L4
    move v0, v1
    move v2, v3
  :L0
  .line 487
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setMeasuredDimension(II)V
  .line 488
    return-void
  :L1
  .line 475
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v0, v1
    move v2, v1
  .line 476
    goto :L0
  :L2
  .line 479
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    goto :L0
  :L3
  .line 482
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v2, v1
  .line 483
    goto :L0
  .line 473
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
  .line 439
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingLeft()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 440
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
  .line 442
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingTop()I
    move-result v0
    sub-int v0, p2, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
  .line 443
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
  .line 444
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 17
  .prologue
  .line 605
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInputEnabled:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->isEnabled()Z
    move-result v0
    if-nez v0, :L2
  :L0
  .line 606
    const/4 v0, 0
  :L1
  .line 788
    return v0
  :L2
  .line 609
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
  .line 610
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 612
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    packed-switch v0, :L29
  .line 788
    const/4 v0, 0
    goto :L1
  :L3
  .line 614
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->resetPattern()V
  .line 615
    invoke-direct { p0, v3, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->detectAndAddHit(FF)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    move-result-object v0
  .line 616
    if-eqz v0, :L6
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    if-eqz v2, :L6
  .line 617
    const/4 v2, 1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
  .line 618
    sget-object v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Correct:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
  .line 619
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    invoke-interface { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;->onPatternStart()V
  :L4
  .line 624
    if-eqz v0, :L5
  .line 625
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v2
  .line 626
    iget v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v0
  .line 628
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
  .line 629
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
  .line 631
    sub-float v6, v2, v4
    float-to-int v6, v6
    sub-float v7, v0, v5
    float-to-int v7, v7
    add-float/2addr v2, v4
    float-to-int v2, v2
    add-float/2addr v0, v5
    float-to-int v0, v0
    invoke-virtual { p0, v6, v7, v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate(IIII)V
  :L5
  .line 634
    iput v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
  .line 635
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
  .line 641
    const/4 v0, 1
    goto :L1
  :L6
  .line 620
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    if-eqz v2, :L4
  .line 621
    const/4 v2, 0
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
  .line 622
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    invoke-interface { v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;->onPatternCleared()V
    goto :L4
  :L7
  .line 644
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L8
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    if-eqz v0, :L8
  .line 645
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
  .line 646
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;->onPatternDetected(Ljava/util/List;)V
  .line 647
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate()V
  :L8
  .line 654
    const/4 v0, 1
    goto :L1
  :L9
  .line 656
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v9
  .line 657
    invoke-direct { p0, v3, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->detectAndAddHit(FF)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    move-result-object v10
  .line 658
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v11
  .line 659
    if-eqz v10, :L10
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    if-eqz v0, :L10
    const/4 v0, 1
    if-ne v11, v0, :L10
  .line 660
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
  .line 661
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;->onPatternStart()V
  :L10
  .line 665
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
    sub-float v0, v3, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 666
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
    sub-float v2, v1, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 667
    add-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    const v4, 1008981770
    mul-float/2addr v2, v4
    cmpl-float v0, v0, v2
    if-lez v0, :L18
  .line 668
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
  .line 669
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
  .line 671
    iput v3, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
  .line 672
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
  .line 674
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
    if-eqz v0, :L26
    if-lez v11, :L26
  .line 675
    iget-object v12, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
  .line 676
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mDiameterFactor:F
    mul-float/2addr v0, v2
    const/high16 v2, 0x3f000000
    mul-float v13, v0, v2
  .line 678
    add-int/lit8 v0, v11, -1
    invoke-virtual { v12, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 680
    iget v2, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v6
  .line 681
    iget v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v2
  .line 688
    iget-object v14, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInvalidate:Landroid/graphics/Rect;
  .line 690
    cmpg-float v0, v6, v3
    if-gez v0, :L19
    move v7, v3
    move v8, v6
  :L11
  .line 698
    cmpg-float v0, v2, v1
    if-gez v0, :L20
    move v0, v1
    move v3, v2
  :L12
  .line 707
    sub-float v1, v8, v13
    float-to-int v1, v1
    sub-float/2addr v3, v13
    float-to-int v3, v3
    add-float/2addr v7, v13
    float-to-int v7, v7
    add-float/2addr v0, v13
    float-to-int v0, v0
    invoke-virtual { v14, v1, v3, v7, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 710
    cmpg-float v0, v6, v5
    if-gez v0, :L21
    move v3, v5
    move v7, v6
  :L13
  .line 718
    cmpg-float v0, v2, v4
    if-gez v0, :L22
    move v0, v4
    move v1, v2
  :L14
  .line 727
    sub-float v2, v7, v13
    float-to-int v2, v2
    sub-float/2addr v1, v13
    float-to-int v1, v1
    add-float/2addr v3, v13
    float-to-int v3, v3
    add-float/2addr v0, v13
    float-to-int v0, v0
    invoke-virtual { v14, v2, v1, v3, v0 }, Landroid/graphics/Rect;->union(IIII)V
  .line 731
    if-eqz v10, :L17
  .line 732
    iget v0, v10, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v4
  .line 733
    iget v0, v10, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v2
  .line 735
    const/4 v0, 2
    if-lt v11, v0, :L25
  .line 737
    add-int/lit8 v0, v11, -1
    sub-int v1, v11, v9
    sub-int/2addr v0, v1
    invoke-virtual { v12, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 738
    iget v1, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v5
  .line 739
    iget v0, v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v1
  .line 741
    cmpg-float v0, v4, v5
    if-gez v0, :L23
    move v3, v5
    move v6, v4
  :L15
  .line 749
    cmpg-float v0, v2, v1
    if-gez v0, :L24
    move v0, v1
    move v5, v2
  :L16
  .line 761
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
  .line 762
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mSquareHeight:F
    const/high16 v4, 0x40000000
    div-float/2addr v2, v4
  .line 764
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
  .line 769
    invoke-virtual { p0, v14 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate(Landroid/graphics/Rect;)V
  :L18
  .line 774
    const/4 v0, 1
    goto/16 :L1
  :L19
    move v7, v6
    move v8, v3
  .line 695
    goto :L11
  :L20
    move v0, v2
    move v3, v1
  .line 703
    goto :L12
  :L21
    move v3, v6
    move v7, v5
  .line 715
    goto :L13
  :L22
    move v0, v2
    move v1, v4
  .line 723
    goto :L14
  :L23
    move v3, v4
    move v6, v5
  .line 746
    goto :L15
  :L24
    move v0, v2
    move v5, v1
  .line 754
    goto :L16
  :L25
    move v0, v2
    move v3, v4
    move v5, v2
    move v6, v4
  .line 758
    goto :L16
  :L26
  .line 771
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate()V
    goto :L18
  :L27
  .line 776
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->resetPattern()V
  .line 777
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    if-eqz v0, :L28
  .line 778
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternInProgress:Z
  .line 779
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;->onPatternCleared()V
  :L28
  .line 786
    const/4 v0, 1
    goto/16 :L1
  .line 612
  :L29
  .packed-switch 0
    :L3
    :L7
    :L9
    :L27
  .end packed-switch
.end method

.method public setDisplayMode(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;)V
  .registers 4
  .prologue
  .line 379
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDisplayMode:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
  .line 380
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;->Animate:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;
    if-ne p1, v0, :L1
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
  .line 382
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "you must have a pattern to animate if you want to set the display mode to animate"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 385
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mAnimatingPeriodStart:J
  .line 386
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 387
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getColumn()I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterXForColumn(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressX:F
  .line 388
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getRow()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->getCenterYForRow(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInProgressY:F
  .line 389
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPatternDrawLookup()V
  :L1
  .line 391
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->invalidate()V
  .line 392
    return-void
.end method

.method public setInStealthMode(Z)V
  .registers 2
  .prologue
  .line 333
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mInStealthMode:Z
  .line 334
    return-void
.end method

.method public setOnPatternListener(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;)V
  .registers 2
  .prologue
  .line 352
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mOnPatternListener:Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
  .line 353
    return-void
.end method

.method public setPattern(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 364
    invoke-direct { p0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->clearPatternDrawLookup()V
  .line 365
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .line 366
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mPatternDrawLookup:[[Z
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getRow()I
    move-result v3
    aget-object v2, v2, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->getColumn()I
    move-result v0
    const/4 v3, 1
    aput-boolean v3, v2, v0
    goto :L0
  :L1
  .line 369
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->setDisplayMode(Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$DisplayMode;)V
  .line 370
    return-void
.end method

.method public setTactileFeedbackEnabled(Z)V
  .registers 2
  .prologue
  .line 343
    iput-boolean p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;->mTactileFeedbackEnabled:Z
  .line 344
    return-void
.end method
