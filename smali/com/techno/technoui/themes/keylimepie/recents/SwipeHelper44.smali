.class public Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/recents/Gefingerpoken44;
.source "SwipeHelper44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
  }
.end annotation

.field final static ALPHA_FADE_END:F = 0.5F

.field public static ALPHA_FADE_START:F = 0.0F

.field private final static CONSTRAIN_SWIPE:Z = true

.field private final static DEBUG:Z = false

.field private final static DEBUG_INVALIDATE:Z = false

.field private final static DISMISS_IF_SWIPED_FAR_ENOUGH:Z = true

.field private final static FADE_OUT_DURING_SWIPE:Z = true

.field private final static SLOW_ANIMATIONS:Z = false

.field private final static SNAP_ANIM_LEN:I = 150

.field final static TAG:Ljava/lang/String; = "com.android.systemui.SwipeHelper44"

.field public final static X:I = 0

.field public final static Y:I = 1

.field private static sLinearInterpolator:Landroid/view/animation/LinearInterpolator;

.field private DEFAULT_ESCAPE_ANIMATION_DURATION:I

.field private MAX_DISMISS_VELOCITY:I

.field private MAX_ESCAPE_ANIMATION_DURATION:I

.field private SWIPE_ESCAPE_VELOCITY:F

.field private mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;

.field private mCanCurrViewBeDimissed:Z

.field private mCurrAnimView:Landroid/view/View;

.field private mCurrView:Landroid/view/View;

.field private mDensityScale:F

.field private mDragging:Z

.field private mHandler:Landroid/os/Handler;

.field private mInitialTouchPos:F

.field private mLongPressListener:Landroid/view/View$OnLongClickListener;

.field private mLongPressSent:Z

.field private mLongPressTimeout:J

.field private mMinAlpha:F

.field private mPagingTouchSlop:F

.field private mSwipeDirection:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mWatchLongPress:Ljava/lang/Runnable;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 32
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->sLinearInterpolator:Landroid/view/animation/LinearInterpolator;
  .line 40
    const/4 v0, 0
    sput v0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->ALPHA_FADE_START:F
    return-void
.end method

.method public constructor <init>(ILcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;FF)V
  .registers 7
  .prologue
  .line 65
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    const/high16 v0, 0x42c80000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->SWIPE_ESCAPE_VELOCITY:F
  .line 35
    const/16 v0, 200
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->DEFAULT_ESCAPE_ANIMATION_DURATION:I
  .line 36
    const/16 v0, 400
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->MAX_ESCAPE_ANIMATION_DURATION:I
  .line 37
    const/16 v0, 2000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->MAX_DISMISS_VELOCITY:I
  .line 44
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mMinAlpha:F
  .line 66
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
  .line 67
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mHandler:Landroid/os/Handler;
  .line 68
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
  .line 69
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 70
    iput p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDensityScale:F
  .line 71
    iput p4, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mPagingTouchSlop:F
  .line 73
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x3fc00000
    mul-float/2addr v0, v1
    float-to-long v0, v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressTimeout:J
  .line 74
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Landroid/view/View;
  .registers 2
  .prologue
  .line 20
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Z
  .registers 2
  .prologue
  .line 20
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressSent:Z
    return v0
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Z)Z
  .registers 2
  .prologue
  .line 20
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressSent:Z
    return p1
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Landroid/view/View$OnLongClickListener;
  .registers 2
  .prologue
  .line 20
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressListener:Landroid/view/View$OnLongClickListener;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
  .registers 2
  .prologue
  .line 20
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
  .registers 3
  .prologue
  .line 20
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->updateAlphaFromOffset(Landroid/view/View;Z)V
    return-void
.end method

.method private createTranslationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
  .registers 6
  .prologue
  .line 102
  .line 103
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
    if-nez v0, :L1
    const-string v0, "translationX"
  :L0
    const/4 v1, 1
    new-array v1, v1, [F
    const/4 v2, 0
    aput p2, v1, v2
  .line 102
    invoke-static { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 104
    return-object v0
  :L1
  .line 103
    const-string v0, "translationY"
    goto :L0
.end method

.method private getAlphaForOffset(Landroid/view/View;)F
  .registers 7
  .prologue
    const/high16 v0, 0x3f800000
  .line 130
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getSize(Landroid/view/View;)F
    move-result v1
  .line 131
    const/high16 v2, 0x3f000000
    mul-float/2addr v2, v1
  .line 133
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v3
  .line 134
    sget v4, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->ALPHA_FADE_START:F
    mul-float/2addr v4, v1
    cmpl-float v4, v3, v4
    if-ltz v4, :L1
  .line 135
    sget v4, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->ALPHA_FADE_START:F
    mul-float/2addr v1, v4
    sub-float v1, v3, v1
    div-float/2addr v1, v2
    sub-float/2addr v0, v1
  :L0
  .line 139
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mMinAlpha:F
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
  :L1
  .line 136
    sget v4, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->ALPHA_FADE_START:F
    sub-float v4, v0, v4
    mul-float/2addr v4, v1
    cmpg-float v4, v3, v4
    if-gez v4, :L0
  .line 137
    sget v4, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->ALPHA_FADE_START:F
    mul-float/2addr v1, v4
    add-float/2addr v1, v3
    div-float/2addr v1, v2
    add-float/2addr v0, v1
    goto :L0
.end method

.method private getPerpendicularVelocity(Landroid/view/VelocityTracker;)F
  .registers 3
  .prologue
  .line 108
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
  :L0
    return v0
  :L1
  .line 109
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
    goto :L0
.end method

.method private getPos(Landroid/view/MotionEvent;)F
  .registers 3
  .prologue
  .line 89
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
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
  .line 121
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    int-to-float v0, v0
  :L0
    return v0
  :L1
  .line 122
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    int-to-float v0, v0
    goto :L0
.end method

.method private getTranslation(Landroid/view/View;)F
  .registers 3
  .prologue
  .line 93
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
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
  .line 97
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
    if-nez v0, :L1
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
  :L0
    return v0
  :L1
  .line 98
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v0
    goto :L0
.end method

.method public static invalidateGlobalRegion(Landroid/view/View;)V
  .registers 6
  .prologue
  .line 157
    new-instance v0, Landroid/graphics/RectF;
  .line 159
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
  .line 157
    invoke-static { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->invalidateGlobalRegion(Landroid/view/View;Landroid/graphics/RectF;)V
  .line 160
    return-void
.end method

.method public static invalidateGlobalRegion(Landroid/view/View;Landroid/graphics/RectF;)V
  .registers 8
  :L0
  .prologue
  .line 168
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/view/View;
    if-eqz v0, :L1
  .line 169
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 170
    invoke-virtual { v0 }, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 171
    iget v1, p1, Landroid/graphics/RectF;->left:F
    float-to-double v2, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-int v1, v2
    iget v2, p1, Landroid/graphics/RectF;->top:F
    float-to-double v2, v2
  .line 172
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-int v2, v2
    iget v3, p1, Landroid/graphics/RectF;->right:F
    float-to-double v4, v3
  .line 173
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v3, v4
    iget v4, p1, Landroid/graphics/RectF;->bottom:F
    float-to-double v4, v4
  .line 174
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v4, v4
  .line 171
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/view/View;->invalidate(IIII)V
    move-object p0, v0
    goto :L0
  :L1
  .line 182
    return-void
.end method

.method private setTranslation(Landroid/view/View;F)V
  .registers 4
  .prologue
  .line 113
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
    if-nez v0, :L1
  .line 114
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationX(F)V
  :L0
  .line 118
    return-void
  :L1
  .line 116
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationY(F)V
    goto :L0
.end method

.method private updateAlphaFromOffset(Landroid/view/View;Z)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 143
    if-eqz p2, :L1
  .line 144
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getAlphaForOffset(Landroid/view/View;)F
    move-result v0
  .line 145
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-eqz v1, :L2
    const/high16 v1, 0x3f800000
    cmpl-float v0, v0, v1
    if-eqz v0, :L2
  .line 146
    const/4 v0, 2
    invoke-virtual { p1, v0, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
  .line 150
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getAlphaForOffset(Landroid/view/View;)F
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
  :L1
  .line 152
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->invalidateGlobalRegion(Landroid/view/View;)V
  .line 153
    return-void
  :L2
  .line 148
    const/4 v0, 0
    invoke-virtual { p1, v0, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
    goto :L0
.end method

.method public dismissChild(Landroid/view/View;F)V
  .registers 9
  .prologue
    const/4 v4, 0
  .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v2
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v3
  .line 262
    cmpg-float v0, p2, v4
    if-ltz v0, :L1
    cmpl-float v0, p2, v4
    if-nez v0, :L0
  .line 263
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v0
    cmpg-float v0, v0, v4
    if-ltz v0, :L1
  :L0
    cmpl-float v0, p2, v4
    if-nez v0, :L4
  .line 265
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v0
    cmpl-float v0, v0, v4
    if-nez v0, :L4
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mSwipeDirection:I
    const/4 v1, 1
    if-ne v0, v1, :L4
  :L1
  .line 266
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getSize(Landroid/view/View;)F
    move-result v0
    neg-float v0, v0
  :L2
  .line 270
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->MAX_ESCAPE_ANIMATION_DURATION:I
  .line 271
    cmpl-float v4, p2, v4
    if-eqz v4, :L5
  .line 273
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v4
    sub-float v4, v0, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    const/high16 v5, 0x447a0000
    mul-float/2addr v4, v5
  .line 274
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    div-float/2addr v4, v5
    float-to-int v4, v4
  .line 272
    invoke-static { v1, v4 }, Ljava/lang/Math;->min(II)I
    move-result v1
  :L3
  .line 279
    const/4 v4, 2
    const/4 v5, 0
    invoke-virtual { v2, v4, v5 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 280
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->createTranslationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 281
    sget-object v4, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->sLinearInterpolator:Landroid/view/animation/LinearInterpolator;
    invoke-virtual { v0, v4 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 282
    int-to-long v4, v1
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 283
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;
    invoke-direct { v1, p0, p1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 289
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;
    invoke-direct { v1, p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 294
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 295
    return-void
  :L4
  .line 268
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getSize(Landroid/view/View;)F
    move-result v0
    goto :L2
  :L5
  .line 276
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->DEFAULT_ESCAPE_ANIMATION_DURATION:I
    goto :L3
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 6
  .prologue
    const/4 v2, 0
    const/4 v1, 0
  .line 192
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 194
    packed-switch v0, :L5
  :L0
  .line 250
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDragging:Z
    return v0
  :L1
  .line 196
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDragging:Z
  .line 197
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressSent:Z
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
  .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCanCurrViewBeDimissed:Z
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 204
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mInitialTouchPos:F
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressListener:Landroid/view/View$OnLongClickListener;
    if-eqz v0, :L0
  .line 207
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mWatchLongPress:Ljava/lang/Runnable;
    if-nez v0, :L2
  .line 208
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mWatchLongPress:Ljava/lang/Runnable;
  :L2
  .line 219
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mWatchLongPress:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressTimeout:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L3
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressSent:Z
    if-nez v0, :L0
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 228
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
  .line 229
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mInitialTouchPos:F
    sub-float/2addr v0, v1
  .line 230
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mPagingTouchSlop:F
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->onBeginDrag(Landroid/view/View;)V
  .line 232
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDragging:Z
  .line 233
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v1
    sub-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mInitialTouchPos:F
  .line 235
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->removeLongPressCallback()V
    goto/16 :L0
  :L4
  .line 243
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDragging:Z
  .line 244
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
  .line 245
    iput-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
  .line 246
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressSent:Z
  .line 247
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->removeLongPressCallback()V
    goto/16 :L0
  .line 194
  :L5
  .packed-switch 0
    :L1
    :L4
    :L3
    :L4
  .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 16
  .prologue
    const/4 v5, 0
    const/4 v1, 0
    const/4 v2, 1
  .line 317
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressSent:Z
    if-eqz v0, :L1
  :L0
  .line 381
    return v2
  :L1
  .line 321
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDragging:Z
    if-nez v0, :L2
  .line 324
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->removeLongPressCallback()V
    move v2, v1
  .line 325
    goto :L0
  :L2
  .line 328
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 329
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 330
    packed-switch v0, :L22
    goto :L0
  :L3
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
  .line 354
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->MAX_DISMISS_VELOCITY:I
    int-to-float v0, v0
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDensityScale:F
    mul-float/2addr v0, v3
  .line 355
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v4, 1000
    invoke-virtual { v3, v4, v0 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 356
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->SWIPE_ESCAPE_VELOCITY:F
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDensityScale:F
    mul-float/2addr v3, v0
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getVelocity(Landroid/view/VelocityTracker;)F
    move-result v4
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getPerpendicularVelocity(Landroid/view/VelocityTracker;)F
    move-result v6
  .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
  .line 362
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    float-to-double v8, v0
    const-wide v10, 4600877379321698714L
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getSize(Landroid/view/View;)F
    move-result v0
    float-to-double v12, v0
    mul-double/2addr v10, v12
    cmpl-double v0, v8, v10
    if-lez v0, :L15
    move v0, v2
  :L4
  .line 363
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    cmpl-float v3, v7, v3
    if-lez v3, :L18
  .line 364
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    cmpl-float v3, v3, v6
    if-lez v3, :L18
    cmpl-float v3, v4, v5
    if-lez v3, :L16
    move v3, v2
  :L5
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
  .line 365
    invoke-direct { p0, v6 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getTranslation(Landroid/view/View;)F
    move-result v6
    cmpl-float v6, v6, v5
    if-lez v6, :L17
    move v6, v2
  :L6
    if-ne v3, v6, :L18
    move v3, v2
  :L7
  .line 367
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-interface { v6, v7 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v6
    if-eqz v6, :L9
    if-nez v3, :L8
    if-eqz v0, :L9
  :L8
    move v1, v2
  :L9
  .line 370
    if-eqz v1, :L20
  .line 372
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    if-eqz v3, :L19
    move v0, v4
  :L10
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->dismissChild(Landroid/view/View;F)V
    goto/16 :L0
  :L11
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    if-eqz v0, :L0
  .line 334
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getPos(Landroid/view/MotionEvent;)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mInitialTouchPos:F
    sub-float v1, v0, v1
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L21
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->getSize(Landroid/view/View;)F
    move-result v3
  .line 339
    const v0, 1041865114
    mul-float/2addr v0, v3
  .line 340
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpl-float v4, v4, v3
    if-ltz v4, :L14
  .line 341
    cmpl-float v1, v1, v5
    if-lez v1, :L13
  :L12
  .line 346
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->setTranslation(Landroid/view/View;F)V
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrAnimView:Landroid/view/View;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCanCurrViewBeDimissed:Z
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->updateAlphaFromOffset(Landroid/view/View;Z)V
    goto/16 :L0
  :L13
  .line 341
    neg-float v0, v0
    goto :L12
  :L14
  .line 343
    div-float/2addr v1, v3
    float-to-double v4, v1
    const-wide v6, 4609753056924675352L
    mul-double/2addr v4, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v4
    double-to-float v1, v4
    mul-float/2addr v0, v1
    goto :L12
  :L15
    move v0, v1
  .line 362
    goto/16 :L4
  :L16
    move v3, v1
  .line 364
    goto :L5
  :L17
    move v6, v1
  .line 365
    goto :L6
  :L18
    move v3, v1
    goto :L7
  :L19
    move v0, v5
  .line 372
    goto :L10
  :L20
  .line 375
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->onDragCancelled(Landroid/view/View;)V
  .line 376
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCurrView:Landroid/view/View;
    invoke-virtual { p0, v0, v4 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->snapChild(Landroid/view/View;F)V
    goto/16 :L0
  :L21
    move v0, v1
    goto :L12
  .line 330
  :L22
  .packed-switch 1
    :L3
    :L11
    :L3
    :L11
  .end packed-switch
.end method

.method public removeLongPressCallback()V
  .registers 3
  .prologue
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mWatchLongPress:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 186
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mWatchLongPress:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 187
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mWatchLongPress:Ljava/lang/Runnable;
  :L0
  .line 189
    return-void
.end method

.method public setDensityScale(F)V
  .registers 2
  .prologue
  .line 81
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mDensityScale:F
  .line 82
    return-void
.end method

.method public setLongPressListener(Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .prologue
  .line 77
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mLongPressListener:Landroid/view/View$OnLongClickListener;
  .line 78
    return-void
.end method

.method public setMinAlpha(F)V
  .registers 2
  .prologue
  .line 126
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mMinAlpha:F
  .line 127
    return-void
.end method

.method public setPagingTouchSlop(F)V
  .registers 2
  .prologue
  .line 85
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mPagingTouchSlop:F
  .line 86
    return-void
.end method

.method public snapChild(Landroid/view/View;F)V
  .registers 9
  .prologue
  .line 298
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    invoke-interface { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
  .line 299
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->mCallback:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    invoke-interface { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->canChildBeDismissed(Landroid/view/View;)Z
    move-result v1
  .line 300
    const/4 v2, 0
    invoke-direct { p0, v0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->createTranslationAnimation(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 301
    const/16 v3, 150
  .line 302
    int-to-long v4, v3
    invoke-virtual { v2, v4, v5 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 303
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$4;
    invoke-direct { v3, p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
    invoke-virtual { v2, v3 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 308
    new-instance v3, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;
    invoke-direct { v3, p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
    invoke-virtual { v2, v3 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 313
    invoke-virtual { v2 }, Landroid/animation/ObjectAnimator;->start()V
  .line 314
    return-void
.end method
