.class public Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/Gefingerpoken;
.source "SwipeHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;,
    Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
  }
.end annotation

.field private final static CONSTRAIN_SWIPE:Z = true

.field private final static DEBUG:Z = false

.field private final static DEBUG_INVALIDATE:Z = false

.field private final static DISMISS_IF_SWIPED_FAR_ENOUGH:Z = true

.field private final static FADE_OUT_DURING_SWIPE:Z = true

.field private final static SLOW_ANIMATIONS:Z = false

.field private final static SNAP_ANIM_LEN:I = 150

.field final static SWIPE_PROGRESS_FADE_END:F = 0.5F

.field public static SWIPE_PROGRESS_FADE_START:F = 0.0F

.field final static TAG:Ljava/lang/String; = "com.techno.technoui.themes.lollipop.panel.SwipeHelper"

.field public final static X:I = 0

.field public final static Y:I = 1

.field private static sLinearInterpolator:Landroid/view/animation/LinearInterpolator;

.field private DEFAULT_ESCAPE_ANIMATION_DURATION:I

.field private MAX_DISMISS_VELOCITY:I

.field private MAX_ESCAPE_ANIMATION_DURATION:I

.field private SWIPE_ESCAPE_VELOCITY:F

.field private mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;

.field private mCanCurrViewBeDimissed:Z

.field private mCurrAnimView:Landroid/view/View;

.field private mCurrView:Landroid/view/View;

.field private mDensityScale:F

.field private mDragging:Z

.field private mFalsingThreshold:I

.field private final mFastOutLinearInInterpolator:Landroid/view/animation/Interpolator;

.field private mHandler:Landroid/os/Handler;

.field private mInitialTouchPos:F

.field private mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;

.field private mLongPressSent:Z

.field private mLongPressTimeout:J

.field private mMaxSwipeProgress:F

.field private mMinSwipeProgress:F

.field private mPagingTouchSlop:F

.field private mSwipeDirection:I

.field private final mTmpPos:[I

.field private mTouchAboveFalsingThreshold:Z

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mWatchLongPress:Ljava/lang/Runnable;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 49
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->sLinearInterpolator:Landroid/view/animation/LinearInterpolator;
  .line 58
    const/4 v0, 0
    sput v0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_PROGRESS_FADE_START:F
    return-void
.end method

.method public constructor <init>(ILcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;Landroid/content/Context;)V
  .registers 6
  .prologue
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 52
    const/high16 v0, 0x42c80000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_ESCAPE_VELOCITY:F
  .line 53
    const/16 v0, 200
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->DEFAULT_ESCAPE_ANIMATION_DURATION:I
  .line 54
    const/16 v0, 400
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->MAX_ESCAPE_ANIMATION_DURATION:I
  .line 55
    const/16 v0, 2000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->MAX_DISMISS_VELOCITY:I
  .line 62
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mMinSwipeProgress:F
  .line 63
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mMaxSwipeProgress:F
  .line 83
    const/4 v0, 2
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mTmpPos:[I
  .line 88
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
  .line 89
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mHandler:Landroid/os/Handler;
  .line 90
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
  .line 91
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 92
    invoke-virtual { p3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDensityScale:F
  .line 93
    invoke-static { p3 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mPagingTouchSlop:F
  .line 95
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x3fc00000
    mul-float/2addr v0, v1
    float-to-long v0, v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressTimeout:J
  .line 96
    const v0, 17563663
    invoke-static { p3, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mFastOutLinearInInterpolator:Landroid/view/animation/Interpolator;
  .line 98
    invoke-virtual { p3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->swipe_helper_falsing_threshold:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mFalsingThreshold:I
  .line 100
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Landroid/view/View;
  .registers 2
  .prologue
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Z
  .registers 2
  .prologue
  .line 37
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Z)Z
  .registers 2
  .prologue
  .line 37
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)[I
  .registers 2
  .prologue
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mTmpPos:[I
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
  .registers 2
  .prologue
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
  .registers 2
  .prologue
  .line 37
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Z)V
  .registers 3
  .prologue
  .line 37
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->updateSwipeProgressFromOffset(Landroid/view/View;Z)V
    return-void
.end method

.method private createTranslationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
  .registers 6
  .prologue
  .line 128
  .line 129
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
    const-string v0, "translationX"
  :L0
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput p2, v1, v2
  .line 128
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 130
    return-object v0
  :L1
  .line 129
    const-string v0, "translationY"
    goto :L0
.end method

.method private getFalsingThreshold()I
  .registers 3
  .prologue
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->getFalsingThresholdFactor()F
    move-result v0
  .line 475
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mFalsingThreshold:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private getPerpendicularVelocity(Landroid/view/VelocityTracker;)F
  .registers 3
  .prologue
  .line 134
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
  :L0
    return v0
  :L1
  .line 135
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
    goto :L0
.end method

.method private getPos(Landroid/view/MotionEvent;)F
  .registers 3
  .prologue
  .line 115
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  :L0
    return v0
  :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    goto :L0
.end method

.method private getSize(Landroid/view/View;)F
  .registers 3
  .prologue
  .line 147
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    int-to-float v0, v0
  :L0
    return v0
  :L1
  .line 148
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    int-to-float v0, v0
    goto :L0
.end method

.method private getSwipeProgressForOffset(Landroid/view/View;)F
  .registers 7
  .prologue
    const/high16 v0, 0x3f800000
  .line 160
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSize(Landroid/view/View;)F
    move-result v1
  .line 161
    const/high16 v2, 0x3f000000
    mul-float/2addr v2, v1
  .line 163
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v3
  .line 164
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_PROGRESS_FADE_START:F
    mul-float/2addr v4, v1
    cmpl-float v4, v3, v4
    if-ltz v4, :L1
  .line 165
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_PROGRESS_FADE_START:F
    mul-float/2addr v1, v4
    sub-float v1, v3, v1
    div-float/2addr v1, v2
    sub-float/2addr v0, v1
  :L0
  .line 169
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mMinSwipeProgress:F
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mMaxSwipeProgress:F
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    return v0
  :L1
  .line 166
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_PROGRESS_FADE_START:F
    sub-float v4, v0, v4
    mul-float/2addr v4, v1
    cmpg-float v4, v3, v4
    if-gez v4, :L0
  .line 167
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_PROGRESS_FADE_START:F
    mul-float/2addr v1, v4
    add-float/2addr v1, v3
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    goto :L0
.end method

.method private getTranslation(Landroid/view/View;)F
  .registers 3
  .prologue
  .line 119
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
  :L0
    return v0
  :L1
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    goto :L0
.end method

.method private getVelocity(Landroid/view/VelocityTracker;)F
  .registers 3
  .prologue
  .line 123
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
  :L0
    return v0
  :L1
  .line 124
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
    goto :L0
.end method

.method public static invalidateGlobalRegion(Landroid/view/View;)V
  .registers 6
  .prologue
  .line 190
    new-instance v0, Landroid/graphics/RectF;
  .line 192
    invoke-virtual { p0 }, Landroid/view/View;->getLeft()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p0 }, Landroid/view/View;->getTop()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { p0 }, Landroid/view/View;->getRight()I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { p0 }, Landroid/view/View;->getBottom()I
    move-result v4
    int-to-float v4, v4
    invoke-direct { v0, v1, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 190
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->invalidateGlobalRegion(Landroid/view/View;Landroid/graphics/RectF;)V
  .line 193
    return-void
.end method

.method public static invalidateGlobalRegion(Landroid/view/View;Landroid/graphics/RectF;)V
  .registers 8
  :L0
  .prologue
  .line 201
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/view/View;
    if-eqz v0, :L1
  .line 202
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 203
    invoke-virtual { v0 }, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 204
    iget v1, p1, Landroid/graphics/RectF;->left:F
    float-to-double v2, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-int v1, v2
    iget v2, p1, Landroid/graphics/RectF;->top:F
    float-to-double v2, v2
  .line 205
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-int v2, v2
    iget v3, p1, Landroid/graphics/RectF;->right:F
    float-to-double v4, v3
  .line 206
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v3, v4
    iget v4, p1, Landroid/graphics/RectF;->bottom:F
    float-to-double v4, v4
  .line 207
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v4, v4
  .line 204
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/view/View;->invalidate(IIII)V
    move-object p0, v0
    goto :L0
  :L1
  .line 215
    return-void
.end method

.method private setTranslation(Landroid/view/View;F)V
  .registers 4
  .prologue
  .line 139
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    if-nez v0, :L1
  .line 140
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationX(F)V
  :L0
  .line 144
    return-void
  :L1
  .line 142
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationY(F)V
    goto :L0
.end method

.method private updateSwipeProgressFromOffset(Landroid/view/View;Z)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 173
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSwipeProgressForOffset(Landroid/view/View;)F
    move-result v0
  .line 174
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v1, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->updateSwipeProgress(Landroid/view/View;ZF)Z
    move-result v1
    if-nez v1, :L1
  .line 175
    if-eqz p2, :L1
  .line 177
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-eqz v1, :L2
    const/high16 v1, 0x3f800000
    cmpl-float v0, v0, v1
    if-eqz v0, :L2
  .line 178
    const/4 v0, 2
    invoke-virtual { p1, v0, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
  .line 182
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSwipeProgressForOffset(Landroid/view/View;)F
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
  :L1
  .line 185
    invoke-static { p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->invalidateGlobalRegion(Landroid/view/View;)V
  .line 186
    return-void
  :L2
  .line 180
    const/4 v0, 0
    invoke-virtual { p1, v0, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
    goto :L0
.end method

.method public dismissChild(Landroid/view/View;F)V
  .registers 12
  .prologue
    const-wide/16 v4, 0
  .line 298
    const/4 v3, 0
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move-wide v7, v4
    invoke-virtual/range { v0 .. v8 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->dismissChild(Landroid/view/View;FLjava/lang/Runnable;JZJ)V
  .line 299
    return-void
.end method

.method public dismissChild(Landroid/view/View;FLjava/lang/Runnable;JZJ)V
  .registers 20
  .prologue
  .line 311
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v3
  .line 312
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v4
  .line 314
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutDirection()I
    move-result v2
    const/4 v5, 1
    if-ne v2, v5, :L8
    const/4 v2, 1
  :L0
  .line 316
    const/4 v5, 0
    cmpg-float v5, p2, v5
    if-ltz v5, :L3
    const/4 v5, 0
    cmpl-float v5, p2, v5
    if-nez v5, :L1
  .line 317
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v5
    const/4 v6, 0
    cmpg-float v5, v5, v6
    if-ltz v5, :L3
  :L1
    const/4 v5, 0
    cmpl-float v5, p2, v5
    if-nez v5, :L2
  .line 319
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v5
    const/4 v6, 0
    cmpl-float v5, v5, v6
    if-nez v5, :L2
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mSwipeDirection:I
    const/4 v6, 1
    if-eq v5, v6, :L3
  :L2
    const/4 v5, 0
    cmpl-float v5, p2, v5
    if-nez v5, :L9
  .line 321
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v5
    const/4 v6, 0
    cmpl-float v5, v5, v6
    if-nez v5, :L9
    if-eqz v2, :L9
  :L3
  .line 322
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSize(Landroid/view/View;)F
    move-result v2
    neg-float v2, v2
  :L4
  .line 327
    const-wide/16 v6, 0
    cmp-long v5, p7, v6
    if-nez v5, :L5
  .line 328
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->MAX_ESCAPE_ANIMATION_DURATION:I
    int-to-long v6, v5
  .line 329
    const/4 v5, 0
    cmpl-float v5, p2, v5
    if-eqz v5, :L10
  .line 331
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v5
    sub-float v5, v2, v5
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    const/high16 v8, 0x447a0000
    mul-float/2addr v5, v8
  .line 332
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v8
    div-float/2addr v5, v8
    float-to-int v5, v5
    int-to-long v8, v5
  .line 330
    invoke-static { v6, v7, v8, v9 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide p7
  :L5
  .line 341
    const/4 v5, 2
    const/4 v6, 0
    invoke-virtual { v3, v5, v6 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 342
    invoke-direct { p0, v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->createTranslationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 343
    if-eqz p6, :L11
  .line 344
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mFastOutLinearInInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v2, v5 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L6
  .line 348
    move-wide/from16 v0, p7
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 349
    const-wide/16 v6, 0
    cmp-long v5, p4, v6
    if-lez v5, :L7
  .line 350
    move-wide v0, p4
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  :L7
  .line 352
    new-instance v5, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;
    invoke-direct { v5, p0, p1, p3, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Ljava/lang/Runnable;Landroid/view/View;)V
    invoke-virtual { v2, v5 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 361
    new-instance v5, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$3;
    invoke-direct { v5, p0, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Z)V
    invoke-virtual { v2, v5 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 366
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->start()V
  .line 367
    return-void
  :L8
  .line 314
    const/4 v2, 0
    goto/16 :L0
  :L9
  .line 324
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSize(Landroid/view/View;)F
    move-result v2
    goto :L4
  :L10
  .line 335
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->DEFAULT_ESCAPE_ANIMATION_DURATION:I
    int-to-long v0, v5
    move-wide/from16 p7, v0
    goto :L5
  :L11
  .line 346
    sget-object v5, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->sLinearInterpolator:Landroid/view/animation/LinearInterpolator;
    invoke-virtual { v2, v5 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    goto :L6
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v3, 0
    const/4 v2, 1
    const/4 v1, 0
  .line 225
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 227
    packed-switch v0, :L11
  :L0
  .line 290
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDragging:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
    if-eqz v0, :L2
  :L1
    move v1, v2
  :L2
    move v2, v1
  :L3
    return v2
  :L4
  .line 229
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mTouchAboveFalsingThreshold:Z
  .line 230
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDragging:Z
  .line 231
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  .line 234
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
  .line 235
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCanCurrViewBeDimissed:Z
  .line 237
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 238
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mInitialTouchPos:F
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
    if-eqz v0, :L0
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mWatchLongPress:Ljava/lang/Runnable;
    if-nez v0, :L5
  .line 242
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/MotionEvent;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mWatchLongPress:Ljava/lang/Runnable;
  :L5
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mHandler:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mWatchLongPress:Ljava/lang/Runnable;
    iget-wide v4, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressTimeout:J
    invoke-virtual { v0, v3, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L6
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
    if-nez v0, :L0
  .line 265
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 266
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
  .line 267
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mInitialTouchPos:F
    sub-float/2addr v0, v3
  .line 268
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mPagingTouchSlop:F
    cmpl-float v0, v0, v3
    if-lez v0, :L0
  .line 269
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->onBeginDrag(Landroid/view/View;)V
  .line 270
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDragging:Z
  .line 271
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v3
    sub-float/2addr v0, v3
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mInitialTouchPos:F
  .line 273
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->removeLongPressCallback()V
    goto/16 :L0
  :L7
  .line 281
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDragging:Z
    if-nez v0, :L8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
    if-eqz v0, :L10
  :L8
    move v0, v2
  :L9
  .line 282
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDragging:Z
  .line 283
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
  .line 284
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
  .line 285
    iput-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
  .line 286
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->removeLongPressCallback()V
  .line 287
    if-eqz v0, :L0
    goto/16 :L3
  :L10
    move v0, v1
  .line 281
    goto :L9
  .line 227
  :L11
  .packed-switch 0
    :L4
    :L7
    :L6
    :L7
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 16
  .prologue
    const/4 v6, 0
    const/4 v1, 0
    const/4 v2, 1
  .line 390
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressSent:Z
    if-eqz v0, :L1
  :L0
  .line 470
    return v2
  :L1
  .line 394
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDragging:Z
    if-nez v0, :L3
  .line 395
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L2
  .line 399
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    goto :L0
  :L2
  .line 405
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->removeLongPressCallback()V
    move v2, v1
  .line 406
    goto :L0
  :L3
  .line 410
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 411
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 412
    packed-switch v0, :L26
    goto :L0
  :L4
  .line 439
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
  .line 440
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->MAX_DISMISS_VELOCITY:I
    int-to-float v0, v0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDensityScale:F
    mul-float/2addr v0, v3
  .line 441
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v4, 1000
    invoke-virtual { v3, v4, v0 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 442
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->SWIPE_ESCAPE_VELOCITY:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDensityScale:F
    mul-float/2addr v3, v0
  .line 443
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getVelocity(Landroid/view/VelocityTracker;)F
    move-result v5
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getPerpendicularVelocity(Landroid/view/VelocityTracker;)F
    move-result v4
  .line 447
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
  .line 448
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    float-to-double v8, v0
    const-wide v10, 4600877379321698714L
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSize(Landroid/view/View;)F
    move-result v0
    float-to-double v12, v0
    mul-double/2addr v10, v12
    cmpl-double v0, v8, v10
    if-lez v0, :L18
    move v0, v2
  :L5
  .line 449
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    cmpl-float v3, v7, v3
    if-lez v3, :L21
  .line 450
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpl-float v3, v3, v4
    if-lez v3, :L21
    cmpl-float v3, v5, v6
    if-lez v3, :L19
    move v3, v2
  :L6
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
  .line 451
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getTranslation(Landroid/view/View;)F
    move-result v4
    cmpl-float v4, v4, v6
    if-lez v4, :L20
    move v4, v2
  :L7
    if-ne v3, v4, :L21
    move v3, v2
  :L8
  .line 452
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v4 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->isAntiFalsingNeeded()Z
    move-result v4
    if-eqz v4, :L22
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mTouchAboveFalsingThreshold:Z
    if-nez v4, :L22
    move v4, v2
  :L9
  .line 455
    iget-object v7, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    iget-object v8, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-interface { v7, v8 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v7
    if-eqz v7, :L11
    if-nez v4, :L11
    if-nez v3, :L10
    if-eqz v0, :L11
  :L10
  .line 457
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-ne v0, v2, :L11
    move v1, v2
  :L11
  .line 459
    if-eqz v1, :L24
  .line 461
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    if-eqz v3, :L23
    move v0, v5
  :L12
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->dismissChild(Landroid/view/View;F)V
    goto/16 :L0
  :L13
  .line 415
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
  .line 416
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mInitialTouchPos:F
    sub-float v1, v0, v1
  .line 417
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v3
  .line 418
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getFalsingThreshold()I
    move-result v0
    int-to-float v0, v0
    cmpl-float v0, v3, v0
    if-ltz v0, :L14
  .line 419
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mTouchAboveFalsingThreshold:Z
  :L14
  .line 423
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v4 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L25
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->getSize(Landroid/view/View;)F
    move-result v4
  .line 425
    const v0, 1041865114
    mul-float/2addr v0, v4
  .line 426
    cmpl-float v3, v3, v4
    if-ltz v3, :L17
  .line 427
    cmpl-float v1, v1, v6
    if-lez v1, :L16
  :L15
  .line 432
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->setTranslation(Landroid/view/View;F)V
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrAnimView:Landroid/view/View;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCanCurrViewBeDimissed:Z
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->updateSwipeProgressFromOffset(Landroid/view/View;Z)V
    goto/16 :L0
  :L16
  .line 427
    neg-float v0, v0
    goto :L15
  :L17
  .line 429
    div-float/2addr v1, v4
    float-to-double v4, v1
    const-wide v6, 4609753056924675352L
    mul-double/2addr v4, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v4
    double-to-float v1, v4
    mul-float/2addr v0, v1
    goto :L15
  :L18
    move v0, v1
  .line 448
    goto/16 :L5
  :L19
    move v3, v1
  .line 450
    goto/16 :L6
  :L20
    move v4, v1
  .line 451
    goto/16 :L7
  :L21
    move v3, v1
    goto/16 :L8
  :L22
    move v4, v1
  .line 452
    goto/16 :L9
  :L23
    move v0, v6
  .line 461
    goto :L12
  :L24
  .line 464
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->onDragCancelled(Landroid/view/View;)V
  .line 465
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCurrView:Landroid/view/View;
    invoke-virtual { p0, v0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->snapChild(Landroid/view/View;F)V
    goto/16 :L0
  :L25
    move v0, v1
    goto :L15
  .line 412
  :L26
  .packed-switch 1
    :L4
    :L13
    :L4
    :L13
  .end packed-switch
.end method

.method public removeLongPressCallback()V
  .registers 3
  .prologue
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mWatchLongPress:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mWatchLongPress:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 220
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mWatchLongPress:Ljava/lang/Runnable;
  :L0
  .line 222
    return-void
.end method

.method public setDensityScale(F)V
  .registers 2
  .prologue
  .line 107
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mDensityScale:F
  .line 108
    return-void
.end method

.method public setLongPressListener(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;)V
  .registers 2
  .prologue
  .line 103
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mLongPressListener:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
  .line 104
    return-void
.end method

.method public setMaxSwipeProgress(F)V
  .registers 2
  .prologue
  .line 156
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mMaxSwipeProgress:F
  .line 157
    return-void
.end method

.method public setMinSwipeProgress(F)V
  .registers 2
  .prologue
  .line 152
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mMinSwipeProgress:F
  .line 153
    return-void
.end method

.method public setPagingTouchSlop(F)V
  .registers 2
  .prologue
  .line 111
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mPagingTouchSlop:F
  .line 112
    return-void
.end method

.method public snapChild(Landroid/view/View;F)V
  .registers 9
  .prologue
  .line 370
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
  .line 371
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v1
  .line 372
    const/4 v2, 0
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->createTranslationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 373
    const/16 v3, 150
  .line 374
    int-to-long v4, v3
    invoke-virtual { v2, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 375
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$4;
    invoke-direct { v3, p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Z)V
    invoke-virtual { v2, v3 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 380
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;
    invoke-direct { v3, p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Z)V
    invoke-virtual { v2, v3 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 386
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->start()V
  .line 387
    return-void
.end method
