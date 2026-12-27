.class public Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;
.super Landroid/view/View;
.source "Rotary20.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
  }
.end annotation

.field private final static ARROW_SCRUNCH_DIP:I = 6

.field private final static DBG:Z = false

.field private final static EDGE_PADDING_DIP:I = 9

.field private final static EDGE_TRIGGER_DIP:I = 100

.field public final static HORIZONTAL:I = 0

.field public final static LEFT_HANDLE_GRABBED:I = 1

.field private final static LOG_TAG:Ljava/lang/String; = "Rotary20"

.field public final static NOTHING_GRABBED:I = 0

.field final static OUTER_ROTARY_RADIUS_DIP:I = 390

.field public final static RIGHT_HANDLE_GRABBED:I = 2

.field final static ROTARY_STROKE_WIDTH_DIP:I = 83

.field final static SNAP_BACK_ANIMATION_DURATION_MILLIS:I = 300

.field final static SPIN_ANIMATION_DURATION_MILLIS:I = 800

.field public final static VERTICAL:I = 1

.field private final static VIBRATE_LONG:J = 20L

.field private final static VIBRATE_SHORT:J = 20L

.field private final static VISUAL_DEBUG:Z

.field private mAnimating:Z

.field private mAnimatingDeltaXEnd:I

.field private mAnimatingDeltaXStart:I

.field private mAnimationDuration:J

.field private mAnimationStartTime:J

.field private mArrowLongLeft:Landroid/graphics/Bitmap;

.field private mArrowLongRight:Landroid/graphics/Bitmap;

.field final mArrowMatrix:Landroid/graphics/Matrix;

.field private mArrowShortLeftAndRight:Landroid/graphics/Bitmap;

.field private mBackground:Landroid/graphics/Bitmap;

.field private mBackgroundHeight:I

.field private mBackgroundWidth:I

.field final mBgMatrix:Landroid/graphics/Matrix;

.field private mDensity:F

.field private mDimple:Landroid/graphics/Bitmap;

.field private mDimpleDim:Landroid/graphics/Bitmap;

.field private mDimpleSpacing:I

.field private mDimpleWidth:I

.field private mDimplesOfFling:I

.field private mEdgeTriggerThresh:I

.field private mGrabbedState:I

.field private final mInnerRadius:I

.field private mInterpolator:Landroid/view/animation/DecelerateInterpolator;

.field private mLeftHandleIcon:Landroid/graphics/Bitmap;

.field private mLeftHandleX:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mOnDialTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;

.field private mOrientation:I

.field private final mOuterRadius:I

.field private mPaint:Landroid/graphics/Paint;

.field private mRightHandleIcon:Landroid/graphics/Bitmap;

.field private mRightHandleX:I

.field private mRotaryOffsetX:I

.field private mTriggered:Z

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mVibrator:Landroid/os/Vibrator;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 161
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 162
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 168
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 74
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 78
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimating:Z
  .line 86
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mPaint:Landroid/graphics/Paint;
  .line 89
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBgMatrix:Landroid/graphics/Matrix;
  .line 90
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
  .line 95
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
  .line 104
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
  .line 152
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
  .line 170
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOrientation:I
  .line 172
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getResources()Landroid/content/res/Resources;
  .line 173
    invoke-static { p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->design(Landroid/content/Context;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
  .line 177
    const-string v0, "l20_jog_dial_bg"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackground:Landroid/graphics/Bitmap;
  .line 178
    const-string v0, "l20_jog_dial_dimple"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimple:Landroid/graphics/Bitmap;
  .line 179
    const-string v0, "l20_jog_dial_dimple_dim"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
  .line 181
    const-string v0, "l20_jog_dial_arrow_long_left_green"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowLongLeft:Landroid/graphics/Bitmap;
  .line 182
    const-string v0, "l20_jog_dial_arrow_long_right_red"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowLongRight:Landroid/graphics/Bitmap;
  .line 183
    const-string v0, "l20_jog_dial_arrow_short_left_and_right"
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->rid(Ljava/lang/String;)I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowShortLeftAndRight:Landroid/graphics/Bitmap;
  .line 185
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 0x3f800000
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInterpolator:Landroid/view/animation/DecelerateInterpolator;
  .line 187
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
    const/high16 v1, 0x42c80000
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mEdgeTriggerThresh:I
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimple:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleWidth:I
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackground:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackground:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundHeight:I
  .line 193
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
    const/high16 v1, 0x43c30000
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOuterRadius:I
  .line 194
    const v0, 1134133248
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInnerRadius:I
  .line 196
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 197
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    mul-int/lit8 v1, v1, 2
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mMinimumVelocity:I
  .line 198
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mMaximumVelocity:I
  .line 199
    return-void
.end method

.method static design(Landroid/content/Context;)F
  .registers 3
  .prologue
  .line 207
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 208
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x43a00000
    div-float/2addr v0, v1
    return v0
.end method

.method private dispatchTriggerEvent(I)V
  .registers 4
  .prologue
  .line 717
    const-wide/16 v0, 20
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->vibrate(J)V
  .line 718
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOnDialTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
    if-eqz v0, :L0
  .line 719
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOnDialTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;->onDialTrigger(Landroid/view/View;I)V
  :L0
  .line 721
    return-void
.end method

.method private drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  .registers 8
  .prologue
  .line 696
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
  .line 697
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
  .line 699
    div-int/lit8 v0, v0, 2
    sub-int v0, p3, v0
    int-to-float v0, v0
    div-int/lit8 v1, v1, 2
    sub-int v1, p4, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p2, p1, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 700
    return-void
.end method

.method private getBitmapFor(I)Landroid/graphics/Bitmap;
  .registers 5
  .prologue
  .line 212
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
  .line 213
    const/4 v1, 1
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z
  .line 214
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
    const/high16 v2, 0x43200000
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I
  .line 215
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-static { v1, p1, v0 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method private getYOnArc(IIII)I
  .registers 9
  .prologue
  .line 475
    sub-int v0, p3, p2
    div-int/lit8 v0, v0, 2
  .line 476
    add-int v1, p2, v0
  .line 479
    div-int/lit8 v2, p1, 2
    sub-int/2addr v2, p4
  .line 482
    mul-int v3, v1, v1
    mul-int/2addr v2, v2
    sub-int v2, v3, v2
    int-to-double v2, v2
  .line 483
    invoke-static { v2, v3 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v2
    double-to-int v2, v2
  .line 489
    sub-int/2addr v1, v2
    add-int/2addr v0, v1
    return v0
.end method

.method private isHoriz()Z
  .registers 2
  .prologue
  .line 242
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOrientation:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private log(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 777
    const-string v0, "Rotary20"
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 778
    return-void
.end method

.method private reset()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 668
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimating:Z
  .line 669
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 670
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
  .line 671
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setGrabbedState(I)V
  .line 672
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
  .line 673
    return-void
.end method

.method private rid(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 202
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private setGrabbedState(I)V
  .registers 4
  .prologue
  .line 728
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    if-eq p1, v0, :L0
  .line 729
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
  .line 730
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOnDialTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
    if-eqz v0, :L0
  .line 731
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOnDialTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L0
  .line 734
    return-void
.end method

.method private startAnimation(III)V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 616
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimating:Z
  .line 617
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationStartTime:J
  .line 618
    int-to-long v0, p3
    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationDuration:J
  .line 619
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXStart:I
  .line 620
    iput p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXEnd:I
  .line 621
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setGrabbedState(I)V
  .line 622
    iput v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
  .line 623
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 624
    return-void
.end method

.method private startAnimationWithVelocity(III)V
  .registers 6
  .prologue
  .line 627
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimating:Z
  .line 628
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationStartTime:J
  .line 629
    sub-int v0, p2, p1
    mul-int/lit16 v0, v0, 1000
    div-int/2addr v0, p3
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationDuration:J
  .line 630
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXStart:I
  .line 631
    iput p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXEnd:I
  .line 632
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setGrabbedState(I)V
  .line 633
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 634
    return-void
.end method

.method private updateAnimation()V
  .registers 9
  .prologue
  .line 637
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationStartTime:J
    sub-long v2, v0, v2
  .line 638
    iget-wide v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationDuration:J
    sub-long v4, v0, v2
  .line 639
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXStart:I
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXEnd:I
    sub-int v1, v0, v1
  .line 640
    if-gez v1, :L2
    const/4 v0, 1
  :L0
  .line 642
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    if-gtz v4, :L3
  .line 643
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->reset()V
  :L1
  .line 665
    return-void
  :L2
  .line 640
    const/4 v0, 0
    goto :L0
  :L3
  .line 647
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInterpolator:Landroid/view/animation/DecelerateInterpolator;
    long-to-float v2, v2
    iget-wide v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimationDuration:J
    long-to-float v3, v6
    div-float/2addr v2, v3
  .line 648
    invoke-virtual { v4, v2 }, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F
    move-result v2
  .line 649
    int-to-float v1, v1
    const/high16 v3, 0x3f800000
    sub-float v2, v3, v2
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 650
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimatingDeltaXEnd:I
    add-int/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 655
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
    if-lez v1, :L4
  .line 656
    if-nez v0, :L5
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    mul-int/lit8 v2, v2, -3
    if-ge v1, v2, :L5
  .line 658
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    mul-int/2addr v1, v2
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  :L4
  .line 664
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
    goto :L1
  :L5
  .line 659
    if-eqz v0, :L4
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    mul-int/lit8 v1, v1, 3
    if-le v0, v1, :L4
  .line 661
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    mul-int/2addr v1, v2
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    goto :L4
.end method

.method private declared-synchronized vibrate(J)V
  .catchall { :L0 .. :L1 } :L3
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L4
  .catchall { :L1 .. :L2 } :L3
  .registers 6
  .prologue
  .line 679
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 681
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVibrator:Landroid/os/Vibrator;
  :L1
  .line 684
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVibrator:Landroid/os/Vibrator;
    invoke-virtual { v0, p1, p2 }, Landroid/os/Vibrator;->vibrate(J)V
  :L2
  .line 688
    monitor-exit p0
    return-void
  :L3
  .line 679
    move-exception v0
    monitor-exit p0
    throw v0
  :L4
  .line 685
    move-exception v0
    goto :L2
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 9
  .prologue
    const/high16 v6, 0xc2b40000
    const/4 v5, 0
  .line 299
    invoke-super { p0, p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 301
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getWidth()I
    move-result v3
  .line 310
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getHeight()I
    move-result v4
  .line 313
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimating:Z
    if-eqz v0, :L0
  .line 314
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->updateAnimation()V
  :L0
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackground:Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBgMatrix:Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0 }, Landroid/graphics/Matrix;->reset()V
  .line 322
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    packed-switch v0, :L32
  .line 344
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "invalid mGrabbedState: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 327
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v5, v5 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 328
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v0
    if-nez v0, :L2
  .line 329
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v6, v5, v5 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    int-to-float v1, v4
    invoke-virtual { v0, v5, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  :L2
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowLongLeft:Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
  :L3
  .line 347
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundHeight:I
  .line 348
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v1
    if-eqz v1, :L17
  .line 349
    sub-int v0, v4, v0
  :L4
  .line 366
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    add-int/2addr v2, v1
  .line 367
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInnerRadius:I
    iget v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOuterRadius:I
    invoke-direct { p0, v1, v5, v6, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getYOnArc(IIII)I
    move-result v5
  .line 372
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v1
    if-eqz v1, :L18
    move v1, v2
  :L5
  .line 373
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v6
    if-eqz v6, :L19
    add-int v2, v5, v0
  :L6
  .line 374
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    const/4 v6, 2
    if-eq v5, v6, :L20
  .line 375
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimple:Landroid/graphics/Bitmap;
    invoke-direct { p0, v5, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  .line 376
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleIcon:Landroid/graphics/Bitmap;
    invoke-direct { p0, v5, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  :L7
  .line 384
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v1
    if-eqz v1, :L21
  .line 385
    div-int/lit8 v1, v3, 2
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    add-int/2addr v1, v2
  :L8
  .line 387
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInnerRadius:I
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOuterRadius:I
    invoke-direct { p0, v2, v3, v5, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getYOnArc(IIII)I
    move-result v2
  .line 393
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v3
    if-eqz v3, :L22
  .line 394
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    add-int/2addr v2, v0
    invoke-direct { p0, v3, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  :L9
  .line 403
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    add-int/2addr v2, v1
  .line 404
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInnerRadius:I
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOuterRadius:I
    invoke-direct { p0, v1, v3, v5, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getYOnArc(IIII)I
    move-result v3
  .line 410
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v1
    if-eqz v1, :L23
    move v1, v2
  :L10
  .line 411
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v5
    if-eqz v5, :L24
    add-int v2, v3, v0
  :L11
  .line 412
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    const/4 v5, 1
    if-eq v3, v5, :L25
  .line 413
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimple:Landroid/graphics/Bitmap;
    invoke-direct { p0, v3, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  .line 414
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleIcon:Landroid/graphics/Bitmap;
    invoke-direct { p0, v3, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  :L12
  .line 421
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    add-int/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    sub-int/2addr v1, v2
  .line 422
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleWidth:I
    div-int/lit8 v2, v2, 2
  :L13
  .line 423
    neg-int v3, v2
    if-le v1, v3, :L27
  .line 424
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInnerRadius:I
    iget v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOuterRadius:I
    invoke-direct { p0, v3, v5, v6, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getYOnArc(IIII)I
    move-result v3
  .line 430
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v5
    if-eqz v5, :L26
  .line 431
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    add-int/2addr v3, v0
    invoke-direct { p0, v5, p1, v1, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  :L14
  .line 435
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    sub-int/2addr v1, v3
  .line 436
    goto :L13
  :L15
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v5, v5 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 336
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v0
    if-nez v0, :L16
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v6, v5, v5 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
    sub-int/2addr v1, v4
    add-int/2addr v1, v4
    int-to-float v1, v1
    invoke-virtual { v0, v5, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  :L16
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowLongRight:Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowMatrix:Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    goto/16 :L3
  :L17
  .line 350
    sub-int v0, v3, v0
    goto/16 :L4
  :L18
  .line 372
    add-int v1, v5, v0
    goto/16 :L5
  :L19
  .line 373
    sub-int v2, v4, v2
    goto/16 :L6
  :L20
  .line 378
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    invoke-direct { p0, v5, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
    goto/16 :L7
  :L21
  .line 386
    div-int/lit8 v1, v4, 2
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    add-int/2addr v1, v2
    goto/16 :L8
  :L22
  .line 397
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    add-int/2addr v2, v0
    sub-int v1, v4, v1
    invoke-direct { p0, v3, p1, v2, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
    goto/16 :L9
  :L23
  .line 410
    add-int v1, v3, v0
    goto/16 :L10
  :L24
  .line 411
    sub-int v2, v4, v2
    goto/16 :L11
  :L25
  .line 416
    iget-object v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    invoke-direct { p0, v3, p1, v1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
    goto :L12
  :L26
  .line 433
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    add-int/2addr v3, v0
    sub-int v6, v4, v1
    invoke-direct { p0, v5, p1, v3, v6 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
    goto :L14
  :L27
  .line 439
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    add-int/2addr v1, v3
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    add-int/2addr v1, v3
  .line 440
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getRight()I
    move-result v3
    add-int/2addr v2, v3
  :L28
  .line 441
    if-ge v1, v2, :L31
  .line 442
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundWidth:I
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mInnerRadius:I
    iget v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOuterRadius:I
    invoke-direct { p0, v3, v5, v6, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getYOnArc(IIII)I
    move-result v3
  .line 448
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v5
    if-eqz v5, :L30
  .line 449
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    add-int/2addr v3, v0
    invoke-direct { p0, v5, p1, v1, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
  :L29
  .line 453
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    add-int/2addr v1, v3
  .line 454
    goto :L28
  :L30
  .line 451
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleDim:Landroid/graphics/Bitmap;
    add-int/2addr v3, v0
    sub-int v6, v4, v1
    invoke-direct { p0, v5, p1, v3, v6 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->drawCentered(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;II)V
    goto :L29
  :L31
  .line 455
    return-void
  .line 322
  :L32
  .packed-switch 0
    :L3
    :L1
    :L15
  .end packed-switch
.end method

.method protected onMeasure(II)V
  .registers 7
  .prologue
  .line 278
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v0
    if-eqz v0, :L2
  .line 279
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  :L0
  .line 281
    const/high16 v1, 0x40c00000
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 282
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mArrowShortLeftAndRight:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
  .line 288
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundHeight:I
    add-int/2addr v2, v3
    sub-int v1, v2, v1
  .line 290
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v2
    if-eqz v2, :L3
  .line 291
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setMeasuredDimension(II)V
  :L1
  .line 295
    return-void
  :L2
  .line 280
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    goto :L0
  :L3
  .line 293
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setMeasuredDimension(II)V
    goto :L1
.end method

.method protected onSizeChanged(IIII)V
  .registers 9
  .prologue
    const/4 v3, 0
  .line 220
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/View;->onSizeChanged(IIII)V
  .line 222
    const/high16 v0, 0x41100000
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDensity:F
    mul-float/2addr v0, v1
    float-to-int v1, v0
  .line 223
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleWidth:I
    div-int/lit8 v0, v0, 2
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
  .line 224
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v0
    if-eqz v0, :L2
    move v0, p1
  :L0
  .line 225
    sub-int v1, v0, v1
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleWidth:I
    div-int/lit8 v2, v2, 2
    sub-int/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
  .line 226
    div-int/lit8 v0, v0, 2
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
  .line 229
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBgMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v3, v3 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 230
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v0
    if-nez v0, :L3
  .line 232
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundHeight:I
    sub-int v0, p1, v0
  .line 233
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBgMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0xc2b40000
    invoke-virtual { v1, v2, v3, v3 }, Landroid/graphics/Matrix;->preRotate(FFF)Z
  .line 234
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBgMatrix:Landroid/graphics/Matrix;
    int-to-float v0, v0
    int-to-float v2, p2
    invoke-virtual { v1, v0, v2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  :L1
  .line 239
    return-void
  :L2
    move v0, p2
  .line 224
    goto :L0
  :L3
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBgMatrix:Landroid/graphics/Matrix;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mBackgroundHeight:I
    sub-int v1, p2, v1
    int-to-float v1, v1
    invoke-virtual { v0, v3, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    goto :L1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 11
  .prologue
    const/16 v8, 8
    const/4 v7, 5
    const/4 v6, 2
    const/4 v5, 0
    const/4 v4, 1
  .line 500
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mAnimating:Z
    if-eqz v0, :L1
  :L0
  .line 612
    return v4
  :L1
  .line 503
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L2
  .line 504
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L2
  .line 506
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 508
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getHeight()I
    move-result v1
  .line 510
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v0
    if-eqz v0, :L6
  .line 511
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
  :L3
  .line 513
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleWidth:I
  .line 515
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
  .line 516
    packed-switch v3, :L19
    goto :L0
  :L4
  .line 519
    iput-boolean v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
  .line 520
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    if-eqz v1, :L5
  .line 521
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->reset()V
  .line 522
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  :L5
  .line 524
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    add-int/2addr v1, v2
    if-ge v0, v1, :L7
  .line 525
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 526
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setGrabbedState(I)V
  .line 527
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 528
    const-wide/16 v0, 20
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->vibrate(J)V
    goto :L0
  :L6
  .line 512
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    float-to-int v0, v0
    sub-int v0, v1, v0
    goto :L3
  :L7
  .line 529
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    sub-int/2addr v1, v2
    if-le v0, v1, :L0
  .line 530
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 531
    invoke-direct { p0, v6 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setGrabbedState(I)V
  .line 532
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 533
    const-wide/16 v0, 20
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->vibrate(J)V
    goto :L0
  :L8
  .line 539
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    if-ne v2, v4, :L12
  .line 540
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    sub-int v2, v0, v2
    iput v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 541
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 542
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v2
    if-eqz v2, :L9
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getRight()I
    move-result v1
  :L9
  .line 543
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mEdgeTriggerThresh:I
    sub-int/2addr v1, v2
    if-lt v0, v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
    if-nez v1, :L0
  .line 544
    iput-boolean v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
  .line 545
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->dispatchTriggerEvent(I)V
  .line 546
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 547
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v1, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 548
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v2
    if-eqz v2, :L11
  .line 549
    invoke-virtual { v1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v1
    float-to-int v1, v1
  :L10
  .line 551
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mMinimumVelocity:I
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 552
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    div-int v2, v1, v2
  .line 554
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 552
    invoke-static { v8, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
  .line 555
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    sub-int/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    mul-int/2addr v2, v3
    invoke-direct { p0, v0, v2, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->startAnimationWithVelocity(III)V
    goto/16 :L0
  :L11
  .line 550
    invoke-virtual { v1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v1
    float-to-int v1, v1
    neg-int v1, v1
    goto :L10
  :L12
  .line 560
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    if-ne v1, v6, :L0
  .line 561
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    sub-int v1, v0, v1
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 562
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 563
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mEdgeTriggerThresh:I
    if-gt v0, v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
    if-nez v1, :L0
  .line 564
    iput-boolean v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mTriggered:Z
  .line 565
    invoke-direct { p0, v6 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->dispatchTriggerEvent(I)V
  .line 566
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 567
    const/16 v2, 1000
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mMaximumVelocity:I
    int-to-float v3, v3
    invoke-virtual { v1, v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 568
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->isHoriz()Z
    move-result v2
    if-eqz v2, :L14
  .line 569
    invoke-virtual { v1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v1
    float-to-int v1, v1
  :L13
  .line 571
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mMinimumVelocity:I
    neg-int v2, v2
    invoke-static { v2, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 572
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    div-int v2, v1, v2
  .line 574
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v2
  .line 572
    invoke-static { v8, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
  .line 575
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    sub-int/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimplesOfFling:I
    iget v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mDimpleSpacing:I
    mul-int/2addr v2, v3
    neg-int v2, v2
    invoke-direct { p0, v0, v2, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->startAnimationWithVelocity(III)V
    goto/16 :L0
  :L14
  .line 570
    invoke-virtual { v1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v1
    float-to-int v1, v1
    neg-int v1, v1
    goto :L13
  :L15
  .line 585
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    if-ne v1, v4, :L17
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    sub-int v1, v0, v1
  .line 586
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    if-le v1, v7, :L17
  .line 588
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleX:I
    sub-int/2addr v0, v1
    const/16 v1, 300
    invoke-direct { p0, v0, v5, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->startAnimation(III)V
  :L16
  .line 594
    iput v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRotaryOffsetX:I
  .line 595
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->setGrabbedState(I)V
  .line 596
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 598
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 599
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    goto/16 :L0
  :L17
  .line 589
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mGrabbedState:I
    if-ne v1, v6, :L16
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    sub-int v1, v0, v1
  .line 590
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    if-le v1, v7, :L16
  .line 592
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleX:I
    sub-int/2addr v0, v1
    const/16 v1, 300
    invoke-direct { p0, v0, v5, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->startAnimation(III)V
    goto :L16
  :L18
  .line 604
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->reset()V
  .line 605
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 606
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 607
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 608
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mVelocityTracker:Landroid/view/VelocityTracker;
    goto/16 :L0
  .line 516
  :L19
  .packed-switch 0
    :L4
    :L15
    :L8
    :L18
  .end packed-switch
.end method

.method public setLeftHandleResource(I)V
  .registers 3
  .prologue
  .line 254
    if-eqz p1, :L0
  .line 255
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mLeftHandleIcon:Landroid/graphics/Bitmap;
  :L0
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 258
    return-void
.end method

.method public setOnDialTriggerListener(Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;)V
  .registers 2
  .prologue
  .line 710
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mOnDialTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20$OnDialTriggerListener;
  .line 711
    return-void
.end method

.method public setRightHandleResource(I)V
  .registers 3
  .prologue
  .line 269
    if-eqz p1, :L0
  .line 270
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->getBitmapFor(I)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->mRightHandleIcon:Landroid/graphics/Bitmap;
  :L0
  .line 272
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Rotary20;->invalidate()V
  .line 273
    return-void
.end method
