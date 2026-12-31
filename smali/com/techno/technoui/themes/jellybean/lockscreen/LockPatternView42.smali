.class public Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;
.super Landroid/view/View;
.source "LockPatternView42.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;,
    Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  }
.end annotation

.field private final static ASPECT_LOCK_HEIGHT:I = 2

.field private final static ASPECT_LOCK_WIDTH:I = 1

.field private final static ASPECT_SQUARE:I = 0

.field private final static MILLIS_PER_CIRCLE_ANIMATING:I = 700

.field private final static PROFILE_DRAWING:Z = false

.field final static STATUS_BAR_HEIGHT:I = 25

.field private final static TAG:Ljava/lang/String; = "LockPatternView42"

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

.field private mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;

.field private mPaint:Landroid/graphics/Paint;

.field private mPathPaint:Landroid/graphics/Paint;

.field private mPattern:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;"
    }
  .end annotation
.end field

.field private mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;

.field private mPatternDrawLookup:[[Z

.field private mPatternInProgress:Z

.field private mSkin:Ljava/lang/String;

.field private mSquareHeight:F

.field private mSquareWidth:F

.field private final mStrokeAlpha:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 237
    const/4 v0, 0
    check-cast v0, Landroid/util/AttributeSet;
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 238
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 9
  .prologue
    const/4 v5, 3
    const/4 v4, 1
    const/high16 v3, 0xbf800000
    const/4 v2, 0
  .line 252
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 58
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mDrawingProfilingStarted:Z
  .line 60
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
  .line 61
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
  .line 74
    new-instance v0, Ljava/util/ArrayList;
    const/16 v1, 9
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
  .line 82
    filled-new-array { v5, v5 }, [I
    move-result-object v0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Z
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
  .line 89
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 90
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  .line 94
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Correct:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
  .line 95
    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInputEnabled:Z
  .line 96
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInStealthMode:Z
  .line 97
    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mEnableHapticFeedback:Z
  .line 98
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 100
    const v0, 1036831949
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mDiameterFactor:F
  .line 101
    const/16 v0, 128
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mStrokeAlpha:I
  .line 102
    const v0, 1058642330
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mHitFactor:F
  .line 116
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCurrentPath:Landroid/graphics/Path;
  .line 117
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInvalidate:Landroid/graphics/Rect;
  .line 123
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
  .line 124
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
  .line 234
    const-string v0, "ipt"
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSkin:Ljava/lang/String;
  .line 253
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->init(Landroid/content/Context;)V
  .line 254
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/String;)V
  .registers 10
  .prologue
    const/4 v5, 3
    const/4 v4, 1
    const/high16 v3, 0xbf800000
    const/4 v2, 0
  .line 246
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 58
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mDrawingProfilingStarted:Z
  .line 60
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
  .line 61
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
  .line 74
    new-instance v0, Ljava/util/ArrayList;
    const/16 v1, 9
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
  .line 82
    filled-new-array { v5, v5 }, [I
    move-result-object v0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Z
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
  .line 89
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 90
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  .line 94
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Correct:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
  .line 95
    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInputEnabled:Z
  .line 96
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInStealthMode:Z
  .line 97
    iput-boolean v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mEnableHapticFeedback:Z
  .line 98
    iput-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 100
    const v0, 1036831949
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mDiameterFactor:F
  .line 101
    const/16 v0, 128
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mStrokeAlpha:I
  .line 102
    const v0, 1058642330
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mHitFactor:F
  .line 116
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCurrentPath:Landroid/graphics/Path;
  .line 117
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInvalidate:Landroid/graphics/Rect;
  .line 123
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
  .line 124
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
  .line 234
    const-string v0, "ipt"
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSkin:Ljava/lang/String;
  .line 247
    iput-object p3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSkin:Ljava/lang/String;
  .line 248
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->init(Landroid/content/Context;)V
  .line 249
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 242
    const/4 v0, 0
    check-cast v0, Landroid/util/AttributeSet;
    invoke-direct { p0, p1, v0, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Ljava/lang/String;)V
  .line 243
    return-void
.end method

.method private addCellToPattern(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;)V
  .registers 5
  .prologue
  .line 572
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getRow()I
    move-result v1
    aget-object v0, v0, v1
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getColumn()I
    move-result v1
    const/4 v2, 1
    aput-boolean v2, v0, v1
  .line 573
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 574
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->notifyCellAdded()V
  .line 575
    return-void
.end method

.method private checkForNewHit(FF)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .registers 7
  .prologue
    const/4 v0, 0
  .line 580
    invoke-direct { p0, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getRowHit(F)I
    move-result v1
  .line 581
    if-gez v1, :L1
  :L0
  .line 592
    return-object v0
  :L1
  .line 584
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getColumnHit(F)I
    move-result v2
  .line 585
    if-ltz v2, :L0
  .line 589
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v1
    aget-boolean v3, v3, v2
    if-nez v3, :L0
  .line 592
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->of(II)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    move-result-object v0
    goto :L0
.end method

.method private clearPatternDrawLookup()V
  .registers 6
  .prologue
    const/4 v4, 3
    const/4 v1, 0
  .line 440
    move v2, v1
  :L0
    if-ge v2, v4, :L3
    move v0, v1
  :L1
  .line 441
    if-ge v0, v4, :L2
  .line 442
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
    aget-object v3, v3, v2
    aput-boolean v1, v3, v0
  .line 441
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 440
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 445
    return-void
.end method

.method private detectAndAddHit(FF)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .registers 13
  .prologue
    const/4 v0, 0
    const/4 v9, 2
    const/4 v3, -1
    const/4 v2, 1
  .line 531
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->checkForNewHit(FF)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    move-result-object v5
  .line 532
    if-eqz v5, :L7
  .line 536
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
  .line 537
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L4
  .line 538
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 539
    iget v1, v5, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    sub-int v6, v1, v4
  .line 540
    iget v1, v5, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    sub-int v7, v1, v4
  .line 542
    iget v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
  .line 543
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
  .line 545
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L1
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-eq v8, v2, :L1
  .line 546
    iget v8, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    if-lez v6, :L8
    move v1, v2
  :L0
    add-int/2addr v1, v8
  :L1
  .line 549
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-ne v8, v9, :L9
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    if-eq v6, v2, :L9
  .line 550
    iget v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    if-lez v7, :L2
    move v3, v2
  :L2
    add-int/2addr v0, v3
  :L3
  .line 553
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->of(II)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    move-result-object v0
  :L4
  .line 556
    if-eqz v0, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
    iget v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    aget-object v1, v1, v3
    iget v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    aget-boolean v1, v1, v3
    if-nez v1, :L5
  .line 558
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->addCellToPattern(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;)V
  :L5
  .line 560
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->addCellToPattern(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;)V
  .line 561
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mEnableHapticFeedback:Z
    if-eqz v0, :L6
  .line 562
    const/4 v0, 3
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->performHapticFeedback(II)Z
  :L6
    move-object v0, v5
  :L7
  .line 568
    return-object v0
  :L8
    move v1, v3
  .line 546
    goto :L0
  :L9
    move v0, v4
    goto :L3
.end method

.method private drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;)V
  .registers 20
  .prologue
  .line 1007
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-eq v2, v3, :L2
    const/4 v2, 1
  :L0
  .line 1009
    move-object/from16 v0, p5
    iget v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
  .line 1010
    move-object/from16 v0, p4
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
  .line 1011
    move-object/from16 v0, p5
    iget v5, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
  .line 1012
    move-object/from16 v0, p4
    iget v6, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
  .line 1015
    iget v7, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    float-to-int v7, v7
    iget v8, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    sub-int/2addr v7, v8
    div-int/lit8 v7, v7, 2
  .line 1016
    iget v8, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    float-to-int v8, v8
    iget v9, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    sub-int/2addr v8, v9
    div-int/lit8 v8, v8, 2
  .line 1021
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  :L1
  .line 1022
    iget v9, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
  .line 1023
    iget v10, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
  .line 1026
    sub-int/2addr v3, v4
    int-to-double v12, v3
    sub-int v3, v5, v6
    int-to-double v4, v3
    invoke-static { v12, v13, v4, v5 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v4
    double-to-float v3, v4
  .line 1028
    float-to-double v4, v3
    invoke-static { v4, v5 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v4
    double-to-float v3, v4
    const/high16 v4, 0x42b40000
    add-float/2addr v3, v4
  .line 1031
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    int-to-float v5, v5
    div-float/2addr v4, v5
    const/high16 v5, 0x3f800000
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v4
  .line 1032
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    iget v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    const/high16 v6, 0x3f800000
    invoke-static { v5, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v5
  .line 1033
    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v7, v7
    add-float v7, v7, p2
    int-to-float v8, v8
    add-float v8, v8, p3
    invoke-virtual { v6, v7, v8 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 1034
    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    iget v7, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    div-int/lit8 v7, v7, 2
    int-to-float v7, v7
    iget v8, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    div-int/lit8 v8, v8, 2
    int-to-float v8, v8
    invoke-virtual { v6, v7, v8 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1035
    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v6, v4, v5 }, Landroid/graphics/Matrix;->preScale(FF)Z
  .line 1036
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    neg-int v5, v5
    div-int/lit8 v5, v5, 2
    int-to-float v5, v5
    iget v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    neg-int v6, v6
    div-int/lit8 v6, v6, 2
    int-to-float v6, v6
    invoke-virtual { v4, v5, v6 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1037
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v5, v9
    const/high16 v6, 0x40000000
    div-float/2addr v5, v6
    int-to-float v6, v10
    const/high16 v7, 0x40000000
    div-float/2addr v6, v7
    invoke-virtual { v4, v3, v5, v6 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 1038
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    sub-int v4, v9, v4
    int-to-float v4, v4
    const/high16 v5, 0x40000000
    div-float/2addr v4, v5
    const/4 v5, 0
    invoke-virtual { v3, v4, v5 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1039
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mArrowMatrix:Landroid/graphics/Matrix;
    iget-object v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v2, v3, v4 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1040
    return-void
  :L2
  .line 1007
    const/4 v2, 0
    goto/16 :L0
  :L3
  .line 1021
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
    goto/16 :L1
.end method

.method private drawCircle(Landroid/graphics/Canvas;IIZ)V
  .registers 13
  .prologue
    const/high16 v6, 0x40000000
    const/high16 v7, 0x3f800000
  .line 1052
    if-eqz p4, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInStealthMode:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-eq v0, v1, :L2
  :L0
  .line 1054
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 1055
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  :L1
  .line 1073
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
  .line 1074
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
  .line 1076
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
  .line 1077
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
  .line 1079
    int-to-float v2, v2
    sub-float v2, v4, v2
    div-float/2addr v2, v6
    float-to-int v2, v2
  .line 1080
    int-to-float v3, v3
    sub-float v3, v5, v3
    div-float/2addr v3, v6
    float-to-int v3, v3
  .line 1083
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    int-to-float v5, v5
    div-float/2addr v4, v5
    invoke-static { v4, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v4
  .line 1084
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    iget v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    invoke-static { v5, v7 }, Ljava/lang/Math;->min(FF)F
    move-result v5
  .line 1086
    iget-object v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
    add-int/2addr v2, p2
    int-to-float v2, v2
    add-int/2addr v3, p3
    int-to-float v3, v3
    invoke-virtual { v6, v2, v3 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 1087
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iget v6, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    div-int/lit8 v6, v6, 2
    int-to-float v6, v6
    invoke-virtual { v2, v3, v6 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1088
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v4, v5 }, Landroid/graphics/Matrix;->preScale(FF)Z
  .line 1089
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
    iget v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    neg-int v3, v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    neg-int v4, v4
    div-int/lit8 v4, v4, 2
    int-to-float v4, v4
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 1091
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1092
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCircleMatrix:Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 1093
    return-void
  :L2
  .line 1056
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
    if-eqz v0, :L3
  .line 1058
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 1059
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
    goto :L1
  :L3
  .line 1060
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-ne v0, v1, :L4
  .line 1062
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 1063
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto :L1
  :L4
  .line 1064
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Correct:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-eq v0, v1, :L5
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v1, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Animate:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-ne v0, v1, :L6
  :L5
  .line 1067
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 1068
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    goto/16 :L1
  :L6
  .line 1070
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "unknown display mode "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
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
  .line 303
    const-string v0, "ipt"
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSkin:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 304
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSkin:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { p1, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "_holo"
    const-string v3, ""
    invoke-virtual { v1, v2, v3 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L0
  .line 306
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getContext()Landroid/content/Context;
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
  .line 867
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getCenterYForRow(I)F
  .registers 5
  .prologue
  .line 871
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    const/high16 v2, 0x40000000
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getColumnHit(F)I
  .registers 8
  .prologue
  .line 622
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
  .line 623
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mHitFactor:F
    mul-float v2, v1, v0
  .line 625
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 626
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 628
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 629
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 633
    return v0
  :L2
  .line 626
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 633
    const/4 v0, -1
    goto :L1
.end method

.method private getRowHit(F)I
  .registers 8
  .prologue
  .line 602
    iget v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
  .line 603
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mHitFactor:F
    mul-float v2, v1, v0
  .line 605
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    sub-float v3, v1, v2
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
    add-float/2addr v3, v0
  .line 606
    const/4 v0, 0
  :L0
    const/4 v4, 3
    if-ge v0, v4, :L3
  .line 608
    int-to-float v4, v0
    mul-float/2addr v4, v1
    add-float/2addr v4, v3
  .line 609
    cmpl-float v5, p1, v4
    if-ltz v5, :L2
    add-float/2addr v4, v2
    cmpg-float v4, p1, v4
    if-gtz v4, :L2
  :L1
  .line 613
    return v0
  :L2
  .line 606
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 613
    const/4 v0, -1
    goto :L1
.end method

.method private handleActionDown(Landroid/view/MotionEvent;)V
  .registers 10
  .prologue
    const/high16 v6, 0x40000000
  .line 835
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->resetPattern()V
  .line 836
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 837
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 838
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->detectAndAddHit(FF)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    move-result-object v2
  .line 839
    if-eqz v2, :L2
  .line 840
    const/4 v3, 1
    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 841
    sget-object v3, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Correct:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    iput-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
  .line 842
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->notifyPatternStarted()V
  :L0
  .line 847
    if-eqz v2, :L1
  .line 848
    iget v3, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v3
  .line 849
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v2
  .line 851
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    div-float/2addr v4, v6
  .line 852
    iget v5, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    div-float/2addr v5, v6
  .line 854
    sub-float v6, v3, v4
    float-to-int v6, v6
    sub-float v7, v2, v5
    float-to-int v7, v7
    add-float/2addr v3, v4
    float-to-int v3, v3
    add-float/2addr v2, v5
    float-to-int v2, v2
    invoke-virtual { p0, v6, v7, v3, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate(IIII)V
  :L1
  .line 857
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 858
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  .line 864
    return-void
  :L2
  .line 843
    iget-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
    if-eqz v3, :L0
  .line 844
    const/4 v3, 0
    iput-boolean v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 845
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->notifyPatternCleared()V
    goto :L0
.end method

.method private handleActionMove(Landroid/view/MotionEvent;)V
  .registers 21
  .prologue
  .line 692
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v12
  .line 693
    const/4 v2, 0
    move v11, v2
  :L0
    add-int/lit8 v2, v12, 1
    if-ge v11, v2, :L22
  .line 694
    if-ge v11, v12, :L12
    move-object/from16 v0, p1
    invoke-virtual { v0, v11 }, Landroid/view/MotionEvent;->getHistoricalX(I)F
    move-result v5
  :L1
  .line 695
    if-ge v11, v12, :L13
    move-object/from16 v0, p1
    invoke-virtual { v0, v11 }, Landroid/view/MotionEvent;->getHistoricalY(I)F
    move-result v2
    move v3, v2
  :L2
  .line 696
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v13
  .line 697
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->detectAndAddHit(FF)Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    move-result-object v14
  .line 698
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v15
  .line 699
    if-eqz v14, :L3
    const/4 v2, 1
    if-ne v15, v2, :L3
  .line 700
    const/4 v2, 1
    move-object/from16 v0, p0
    iput-boolean v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 701
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->notifyPatternStarted()V
  :L3
  .line 704
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
    sub-float v2, v5, v2
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 705
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
    sub-float v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
  .line 706
    add-float/2addr v2, v4
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    const v6, 1008981770
    mul-float/2addr v4, v6
    cmpl-float v2, v2, v4
    if-lez v2, :L11
  .line 707
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 708
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  .line 710
    move-object/from16 v0, p0
    iput v5, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 711
    move-object/from16 v0, p0
    iput v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  .line 713
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
    if-eqz v2, :L21
    if-lez v15, :L21
  .line 714
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    move-object/from16 v16, v0
  .line 715
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mDiameterFactor:F
    mul-float/2addr v2, v4
    const/high16 v4, 0x3f000000
    mul-float v17, v2, v4
  .line 717
    add-int/lit8 v2, v15, -1
    move-object/from16 v0, v16
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 719
    iget v4, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v8
  .line 720
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v4
  .line 727
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInvalidate:Landroid/graphics/Rect;
    move-object/from16 v18, v0
  .line 729
    cmpg-float v2, v8, v5
    if-gez v2, :L14
    move v9, v5
    move v10, v8
  :L4
  .line 737
    cmpg-float v2, v4, v3
    if-gez v2, :L15
    move v2, v3
    move v5, v4
  :L5
  .line 746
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
  .line 749
    cmpg-float v2, v8, v7
    if-gez v2, :L16
    move v5, v7
    move v9, v8
  :L6
  .line 757
    cmpg-float v2, v4, v6
    if-gez v2, :L17
    move v2, v6
    move v3, v4
  :L7
  .line 766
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
  .line 770
    if-eqz v14, :L10
  .line 771
    iget v2, v14, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v6
  .line 772
    iget v2, v14, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v4
  .line 774
    const/4 v2, 2
    if-lt v15, v2, :L20
  .line 776
    add-int/lit8 v2, v15, -1
    sub-int v3, v15, v13
    sub-int/2addr v2, v3
    move-object/from16 v0, v16
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 777
    iget v3, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v7
  .line 778
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v3
  .line 780
    cmpg-float v2, v6, v7
    if-gez v2, :L18
    move v5, v7
    move v8, v6
  :L8
  .line 788
    cmpg-float v2, v4, v3
    if-gez v2, :L19
    move v2, v3
    move v7, v4
  :L9
  .line 800
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
    const/high16 v4, 0x40000000
    div-float/2addr v3, v4
  .line 801
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
    const/high16 v6, 0x40000000
    div-float/2addr v4, v6
  .line 803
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
  .line 808
    move-object/from16 v0, p0
    move-object/from16 v1, v18
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate(Landroid/graphics/Rect;)V
  :L11
  .line 693
    add-int/lit8 v2, v11, 1
    move v11, v2
    goto/16 :L0
  :L12
  .line 694
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v5
    goto/16 :L1
  :L13
  .line 695
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    move v3, v2
    goto/16 :L2
  :L14
    move v9, v8
    move v10, v5
  .line 734
    goto/16 :L4
  :L15
    move v2, v4
    move v5, v3
  .line 742
    goto/16 :L5
  :L16
    move v5, v8
    move v9, v7
  .line 754
    goto/16 :L6
  :L17
    move v2, v4
    move v3, v6
  .line 762
    goto/16 :L7
  :L18
    move v5, v6
    move v8, v7
  .line 785
    goto :L8
  :L19
    move v2, v4
    move v7, v3
  .line 793
    goto :L9
  :L20
    move v2, v4
    move v5, v6
    move v7, v4
    move v8, v6
  .line 797
    goto :L9
  :L21
  .line 810
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate()V
    goto :L11
  :L22
  .line 814
    return-void
.end method

.method private handleActionUp(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 822
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 823
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 824
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->notifyPatternDetected()V
  .line 825
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate()V
  :L0
  .line 832
    return-void
.end method

.method private init(Landroid/content/Context;)V
  .registers 8
  .prologue
    const/4 v4, 2
    const/4 v0, 0
    const/4 v3, 1
  .line 261
    const-string v1, "square"
    const-string v2, "square"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 262
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAspect:I
  :L0
  .line 271
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setClickable(Z)V
  .line 273
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 274
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setDither(Z)V
  .line 275
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 276
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    const/16 v2, 128
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 277
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 278
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
  .line 279
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 282
    const-string v1, "ipt_btn_code_lock_default_holo"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
  .line 283
    const-string v1, "ipt_btn_code_lock_touched_holo"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
  .line 284
    const-string v1, "ipt_indicator_code_lock_point_area_default_holo"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
  .line 285
    const-string v1, "ipt_indicator_code_lock_point_area_green_holo"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
  .line 286
    const-string v1, "ipt_indicator_code_lock_point_area_red_holo"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleRed:Landroid/graphics/Bitmap;
  .line 288
    const-string v1, "ipt_indicator_code_lock_drag_direction_green_up"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapArrowGreenUp:Landroid/graphics/Bitmap;
  .line 289
    const-string v1, "ipt_indicator_code_lock_drag_direction_red_up"
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getBitmapFor(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapArrowRedUp:Landroid/graphics/Bitmap;
  .line 292
    const/4 v1, 5
    new-array v1, v1, [Landroid/graphics/Bitmap;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnDefault:Landroid/graphics/Bitmap;
    aput-object v2, v1, v0
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapBtnTouched:Landroid/graphics/Bitmap;
    aput-object v2, v1, v3
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleDefault:Landroid/graphics/Bitmap;
    aput-object v2, v1, v4
    const/4 v2, 3
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleGreen:Landroid/graphics/Bitmap;
    aput-object v3, v1, v2
    const/4 v2, 4
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapCircleRed:Landroid/graphics/Bitmap;
    aput-object v3, v1, v2
  .line 295
    array-length v2, v1
  :L1
    if-ge v0, v2, :L5
    aget-object v3, v1, v0
  .line 296
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
  .line 297
    iget v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapHeight:I
  .line 295
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 263
    const-string v1, "lock_width"
    const-string v2, "square"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 264
    iput v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAspect:I
    goto/16 :L0
  :L3
  .line 265
    const-string v1, "lock_height"
    const-string v2, "square"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 266
    iput v4, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAspect:I
    goto/16 :L0
  :L4
  .line 268
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAspect:I
    goto/16 :L0
  :L5
  .line 300
    return-void
.end method

.method private notifyCellAdded()V
  .registers 3
  .prologue
  .line 392
    const-string v0, "lockscreen_access_pattern_cell_added"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->sendAccessEvent(Ljava/lang/String;)V
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    if-eqz v0, :L0
  .line 394
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;->onPatternCellAdded(Ljava/util/List;)V
  :L0
  .line 396
    return-void
.end method

.method private notifyPatternCleared()V
  .registers 2
  .prologue
  .line 413
    const-string v0, "lockscreen_access_pattern_cleared"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->sendAccessEvent(Ljava/lang/String;)V
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    if-eqz v0, :L0
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;->onPatternCleared()V
  :L0
  .line 417
    return-void
.end method

.method private notifyPatternDetected()V
  .registers 3
  .prologue
  .line 406
    const-string v0, "lockscreen_access_pattern_detected"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->sendAccessEvent(Ljava/lang/String;)V
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    if-eqz v0, :L0
  .line 408
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;->onPatternDetected(Ljava/util/List;)V
  :L0
  .line 410
    return-void
.end method

.method private notifyPatternStarted()V
  .registers 2
  .prologue
  .line 399
    const-string v0, "lockscreen_access_pattern_start"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->sendAccessEvent(Ljava/lang/String;)V
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    if-eqz v0, :L0
  .line 401
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;->onPatternStart()V
  :L0
  .line 403
    return-void
.end method

.method private resetPattern()V
  .registers 2
  .prologue
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 431
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPatternDrawLookup()V
  .line 432
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Correct:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
  .line 433
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate()V
  .line 434
    return-void
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 473
  .line 474
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 475
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 486
    return p2
  :L1
  .line 480
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    goto :L0
  .line 475
  :L2
  .sparse-switch
    -2147483648 -> :L1
    0 -> :L0
  .end sparse-switch
.end method

.method private sendAccessEvent(Ljava/lang/String;)V
  .registers 2
  .prologue
  .line 818
    return-void
.end method

.method public clearPattern()V
  .registers 1
  .prologue
  .line 423
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->resetPattern()V
  .line 424
    return-void
.end method

.method public disableInput()V
  .registers 2
  .prologue
  .line 452
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInputEnabled:Z
  .line 453
    return-void
.end method

.method public enableInput()V
  .registers 2
  .prologue
  .line 459
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInputEnabled:Z
  .line 460
    return-void
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 2
  .prologue
  .line 498
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    mul-int/lit8 v0, v0, 3
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 2
  .prologue
  .line 492
    iget v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mBitmapWidth:I
    mul-int/lit8 v0, v0, 3
    return v0
.end method

.method public isInStealthMode()Z
  .registers 2
  .prologue
  .line 313
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInStealthMode:Z
    return v0
.end method

.method public isTactileFeedbackEnabled()Z
  .registers 2
  .prologue
  .line 320
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mEnableHapticFeedback:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 21
  .prologue
  .line 876
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
  .line 877
    invoke-virtual { v11 }, Ljava/util/ArrayList;->size()I
    move-result v12
  .line 878
    move-object/from16 v0, p0
    iget-object v13, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
  .line 880
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Animate:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-ne v2, v3, :L4
  .line 885
    add-int/lit8 v2, v12, 1
    mul-int/lit16 v2, v2, 700
  .line 886
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v4
    move-object/from16 v0, p0
    iget-wide v6, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAnimatingPeriodStart:J
    sub-long/2addr v4, v6
    long-to-int v3, v4
    rem-int v4, v3, v2
  .line 888
    div-int/lit16 v5, v4, 700
  .line 890
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPatternDrawLookup()V
  .line 891
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v5, :L1
  .line 892
    invoke-virtual { v11, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 893
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getRow()I
    move-result v6
    aget-object v6, v13, v6
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getColumn()I
    move-result v2
    const/4 v7, 1
    aput-boolean v7, v6, v2
  .line 891
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L0
  :L1
  .line 898
    if-lez v5, :L7
    if-ge v5, v12, :L7
    const/4 v2, 1
  :L2
  .line 901
    if-eqz v2, :L3
  .line 902
    rem-int/lit16 v2, v4, 700
    int-to-float v2, v2
    const/high16 v3, 0x442f0000
    div-float v3, v2, v3
  .line 906
    add-int/lit8 v2, v5, -1
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 907
    iget v4, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v4
  .line 908
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v6
  .line 910
    invoke-virtual { v11, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 911
    iget v5, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
  .line 912
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v5
    sub-float/2addr v5, v4
    mul-float/2addr v5, v3
  .line 913
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
  .line 914
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v2
    sub-float/2addr v2, v6
    mul-float/2addr v2, v3
  .line 915
    add-float v3, v4, v5
    move-object/from16 v0, p0
    iput v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 916
    add-float/2addr v2, v6
    move-object/from16 v0, p0
    iput v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  :L3
  .line 919
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate()V
  :L4
  .line 922
    move-object/from16 v0, p0
    iget v14, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
  .line 923
    move-object/from16 v0, p0
    iget v15, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
  .line 925
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mDiameterFactor:F
    mul-float/2addr v2, v14
    const/high16 v3, 0x3f000000
    mul-float/2addr v2, v3
  .line 926
    move-object/from16 v0, p0
    iget-object v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    invoke-virtual { v3, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 928
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mCurrentPath:Landroid/graphics/Path;
    move-object/from16 v16, v0
  .line 929
    invoke-virtual/range { v16 .. v16 }, Landroid/graphics/Path;->rewind()V
  .line 932
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingTop()I
    move-result v17
  .line 933
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingLeft()I
    move-result v18
  .line 935
    const/4 v2, 0
    move v3, v2
  :L5
    const/4 v2, 3
    if-ge v3, v2, :L9
  .line 936
    move/from16 v0, v17
    int-to-float v2, v0
    int-to-float v4, v3
    mul-float/2addr v4, v15
    add-float/2addr v4, v2
  .line 938
    const/4 v2, 0
  :L6
    const/4 v5, 3
    if-ge v2, v5, :L8
  .line 939
    move/from16 v0, v18
    int-to-float v5, v0
    int-to-float v6, v2
    mul-float/2addr v6, v14
    add-float/2addr v5, v6
  .line 940
    float-to-int v5, v5
    float-to-int v6, v4
    aget-object v7, v13, v3
    aget-boolean v7, v7, v2
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-direct { v0, v1, v5, v6, v7 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->drawCircle(Landroid/graphics/Canvas;IIZ)V
  .line 938
    add-int/lit8 v2, v2, 1
    goto :L6
  :L7
  .line 898
    const/4 v2, 0
    goto/16 :L2
  :L8
  .line 935
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto :L5
  :L9
  .line 948
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInStealthMode:Z
    if-eqz v2, :L10
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Wrong:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-ne v2, v3, :L20
  :L10
    const/4 v2, 1
    move v8, v2
  :L11
  .line 952
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2 }, Landroid/graphics/Paint;->getFlags()I
    move-result v2
    and-int/lit8 v2, v2, 2
    if-eqz v2, :L21
    const/4 v2, 1
    move v9, v2
  :L12
  .line 953
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 954
    if-eqz v8, :L14
  .line 955
    const/4 v2, 0
    move v10, v2
  :L13
    add-int/lit8 v2, v12, -1
    if-ge v10, v2, :L14
  .line 956
    invoke-virtual { v11, v10 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 957
    add-int/lit8 v2, v10, 1
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 962
    iget v2, v7, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    aget-object v2, v13, v2
    iget v3, v7, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    aget-boolean v2, v2, v3
    if-nez v2, :L22
  :L14
  .line 973
    if-eqz v8, :L19
  .line 974
    const/4 v4, 0
  .line 975
    const/4 v2, 0
    move v3, v2
  :L15
    if-ge v3, v12, :L16
  .line 976
    invoke-virtual { v11, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 981
    iget v5, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    aget-object v5, v13, v5
    iget v6, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    aget-boolean v5, v5, v6
    if-nez v5, :L23
  :L16
  .line 996
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
    if-nez v2, :L17
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    sget-object v3, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Animate:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-ne v2, v3, :L18
  :L17
    if-eqz v4, :L18
  .line 998
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
    move-object/from16 v0, v16
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  :L18
  .line 1000
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPathPaint:Landroid/graphics/Paint;
    move-object/from16 v0, p1
    move-object/from16 v1, v16
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L19
  .line 1003
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v9 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
  .line 1004
    return-void
  :L20
  .line 948
    const/4 v2, 0
    move v8, v2
    goto :L11
  :L21
  .line 952
    const/4 v2, 0
    move v9, v2
    goto :L12
  :L22
  .line 966
    move/from16 v0, v18
    int-to-float v2, v0
    iget v3, v6, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    int-to-float v3, v3
    mul-float/2addr v3, v14
    add-float v4, v2, v3
  .line 967
    move/from16 v0, v17
    int-to-float v2, v0
    iget v3, v6, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    int-to-float v3, v3
    mul-float/2addr v3, v15
    add-float v5, v2, v3
    move-object/from16 v2, p0
    move-object/from16 v3, p1
  .line 969
    invoke-direct/range { v2 .. v7 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->drawArrow(Landroid/graphics/Canvas;FFLcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;)V
  .line 955
    add-int/lit8 v2, v10, 1
    move v10, v2
    goto/16 :L13
  :L23
  .line 984
    const/4 v4, 1
  .line 986
    iget v5, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->column:I
    move-object/from16 v0, p0
    invoke-direct { v0, v5 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v5
  .line 987
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->row:I
    move-object/from16 v0, p0
    invoke-direct { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v2
  .line 988
    if-nez v3, :L25
  .line 989
    move-object/from16 v0, v16
    invoke-virtual { v0, v5, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  :L24
  .line 975
    add-int/lit8 v2, v3, 1
    move v3, v2
    goto/16 :L15
  :L25
  .line 991
    move-object/from16 v0, v16
    invoke-virtual { v0, v5, v2 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L24
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 638
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 639
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 640
    packed-switch v0, :L5
  :L0
  .line 651
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 652
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 654
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
  :L2
  .line 642
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 645
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 648
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 640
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
  .line 503
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getSuggestedMinimumWidth()I
    move-result v0
  .line 504
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getSuggestedMinimumHeight()I
    move-result v2
  .line 505
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->resolveMeasured(II)I
    move-result v1
  .line 506
    invoke-direct { p0, p2, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->resolveMeasured(II)I
    move-result v0
  .line 508
    iget v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAspect:I
    packed-switch v2, :L4
    move v2, v1
  :L0
  .line 520
    invoke-virtual { p0, v2, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setMeasuredDimension(II)V
  .line 521
    return-void
  :L1
  .line 510
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v0, v1
    move v2, v1
  .line 511
    goto :L0
  :L2
  .line 513
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    move v2, v1
  .line 514
    goto :L0
  :L3
  .line 516
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v1
    move v2, v1
    goto :L0
  .line 508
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
  .line 464
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingLeft()I
    move-result v0
    sub-int v0, p1, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 465
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareWidth:F
  .line 467
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingTop()I
    move-result v0
    sub-int v0, p2, v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
  .line 468
    int-to-float v0, v0
    div-float/2addr v0, v2
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mSquareHeight:F
  .line 469
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 659
    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInputEnabled:Z
    if-eqz v2, :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->isEnabled()Z
    move-result v2
    if-nez v2, :L2
  :L0
    move v0, v1
  :L1
  .line 686
    return v0
  :L2
  .line 663
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
    packed-switch v2, :L7
    move v0, v1
  .line 686
    goto :L1
  :L3
  .line 665
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->handleActionDown(Landroid/view/MotionEvent;)V
    goto :L1
  :L4
  .line 668
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->handleActionUp(Landroid/view/MotionEvent;)V
    goto :L1
  :L5
  .line 671
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->handleActionMove(Landroid/view/MotionEvent;)V
    goto :L1
  :L6
  .line 674
    iget-boolean v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
    if-eqz v2, :L1
  .line 675
    iput-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternInProgress:Z
  .line 676
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->resetPattern()V
  .line 677
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->notifyPatternCleared()V
    goto :L1
  .line 663
  :L7
  .packed-switch 0
    :L3
    :L4
    :L5
    :L6
  .end packed-switch
.end method

.method public setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  .registers 4
  .prologue
  .line 376
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDisplayMode:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
  .line 377
    sget-object v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;->Animate:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;
    if-ne p1, v0, :L1
  .line 378
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
  .line 379
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "you must have a pattern to animate if you want to set the display mode to animate"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L0
  .line 382
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mAnimatingPeriodStart:J
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 384
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getColumn()I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterXForColumn(I)F
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressX:F
  .line 385
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getRow()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->getCenterYForRow(I)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInProgressY:F
  .line 386
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPatternDrawLookup()V
  :L1
  .line 388
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->invalidate()V
  .line 389
    return-void
.end method

.method public setInStealthMode(Z)V
  .registers 2
  .prologue
  .line 330
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mInStealthMode:Z
  .line 331
    return-void
.end method

.method public setOnPatternListener(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;)V
  .registers 2
  .prologue
  .line 349
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mOnPatternListener:Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$OnPatternListener;
  .line 350
    return-void
.end method

.method public setPattern(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
  .line 359
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPattern:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 361
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->clearPatternDrawLookup()V
  .line 362
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 363
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mPatternDrawLookup:[[Z
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getRow()I
    move-result v3
    aget-object v2, v2, v3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getColumn()I
    move-result v0
    const/4 v3, 1
    aput-boolean v3, v2, v0
    goto :L0
  :L1
  .line 366
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->setDisplayMode(Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$DisplayMode;)V
  .line 367
    return-void
.end method

.method public setTactileFeedbackEnabled(Z)V
  .registers 2
  .prologue
  .line 340
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42;->mEnableHapticFeedback:Z
  .line 341
    return-void
.end method
