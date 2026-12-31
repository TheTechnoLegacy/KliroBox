.class public Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;
.super Ljava/lang/Object;
.source "IcsSwipeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;
    }
.end annotation


# static fields
.field private static final ALPHA_FADE_END:F = 0.5f

.field private static final ALPHA_FADE_START:F = 0.0f

.field private static final CONSTRAIN_SWIPE:Z = true

.field private static final DEFAULT_ESCAPE_ANIMATION_DURATION:I = 0xc8

.field private static final DISMISS_IF_SWIPED_FAR_ENOUGH:Z = true

.field private static final FADE_OUT_DURING_SWIPE:Z = true

.field private static final LINEAR:Landroid/view/animation/LinearInterpolator;

.field private static final MAX_DISMISS_VELOCITY:I = 0x7d0

.field private static final MAX_ESCAPE_ANIMATION_DURATION:I = 0x190

.field private static final SNAP_ANIM_LEN:I = 0x96

.field private static final SWIPE_ESCAPE_VELOCITY:F = 100.0f


# instance fields
.field private final callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

.field private canCurrViewBeDismissed:Z

.field private currAnimView:Landroid/view/View;

.field private currView:Landroid/view/View;

.field private densityScale:F

.field private dragging:Z

.field private initialTouchPos:F

.field private pagingTouchSlop:F

.field private final velocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->LINEAR:Landroid/view/animation/LinearInterpolator;

    return-void
.end method

.method public constructor <init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;FF)V
    .locals 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    .line 53
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    .line 54
    iput p2, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->densityScale:F

    .line 55
    iput p3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->pagingTouchSlop:F

    .line 56
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;)Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;
    .locals 1

    .prologue
    .line 14
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;Landroid/view/View;)F
    .locals 1

    .prologue
    .line 14
    invoke-direct {p0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->getAlphaForOffset(Landroid/view/View;)F

    move-result v0

    return v0
.end method

.method static synthetic access$200(Landroid/view/View;)V
    .locals 0

    .prologue
    .line 14
    invoke-static {p0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->invalidateGlobalRegion(Landroid/view/View;)V

    return-void
.end method

.method private getAlphaForOffset(Landroid/view/View;)F
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    .line 60
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v1

    .line 62
    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result v3

    .line 63
    mul-float v4, v1, v5

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_1

    .line 64
    mul-float/2addr v1, v5

    sub-float v1, v3, v1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 69
    :cond_0
    :goto_0
    const v1, 0x3cf5c28f    # 0.03f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 65
    :cond_1
    mul-float v4, v1, v0

    cmpg-float v4, v3, v4

    if-gez v4, :cond_0

    .line 66
    mul-float/2addr v1, v5

    add-float/2addr v1, v3

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    goto :goto_0
.end method

.method private static invalidateGlobalRegion(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 73
    .line 74
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 76
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    move-object p0, v0

    goto :goto_0

    .line 78
    :cond_0
    return-void
.end method


# virtual methods
.method public dismissChild(Landroid/view/View;F)V
    .locals 7

    .prologue
    const/4 v4, 0x0

    .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v3

    .line 124
    cmpg-float v0, p2, v4

    if-ltz v0, :cond_0

    cmpl-float v0, p2, v4

    if-nez v0, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v0

    cmpg-float v0, v0, v4

    if-gez v0, :cond_1

    .line 125
    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    move v1, v0

    .line 129
    :goto_0
    const/16 v0, 0x190

    .line 130
    cmpl-float v4, p2, v4

    if-eqz v4, :cond_2

    .line 132
    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v4

    sub-float v4, v1, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v4, v5

    .line 133
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    div-float/2addr v4, v5

    float-to-int v4, v4

    .line 131
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 138
    :goto_1
    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 139
    const-string v4, "translationX"

    const/4 v5, 0x1

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v1, v5, v6

    invoke-static {v2, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 140
    sget-object v4, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->LINEAR:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {v1, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 141
    int-to-long v4, v0

    invoke-virtual {v1, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 142
    new-instance v0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;

    invoke-direct {v0, p0, p1, v2}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;-><init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 148
    new-instance v0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;

    invoke-direct {v0, p0, v3, v2}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;-><init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;ZLandroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 156
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    .line 157
    return-void

    .line 127
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    move v1, v0

    goto :goto_0

    .line 135
    :cond_2
    const/16 v0, 0xc8

    goto :goto_1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-static {v0, p1}, Lcom/techno/technoui/themes/common/notification/LongPress;->track(Ljava/lang/Object;Landroid/view/MotionEvent;)V

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 82
    packed-switch v0, :pswitch_data_0

    .line 113
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dragging:Z

    return v0

    .line 84
    :pswitch_0
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dragging:Z

    .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->getChildAtPosition(Landroid/view/MotionEvent;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->canCurrViewBeDismissed:Z

    .line 90
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 91
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->initialTouchPos:F

    goto :goto_0

    .line 95
    :pswitch_1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 97
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 98
    iget v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->initialTouchPos:F

    sub-float/2addr v0, v1

    .line 99
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->pagingTouchSlop:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->onBeginDrag(Landroid/view/View;)V

    .line 101
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dragging:Z

    .line 102
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->initialTouchPos:F

    goto :goto_0

    .line 108
    :pswitch_2
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dragging:Z

    .line 109
    iput-object v2, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    .line 110
    iput-object v2, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    goto :goto_0

    nop

    .line 82
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-static {v0, p1}, Lcom/techno/technoui/themes/common/notification/LongPress;->track(Ljava/lang/Object;Landroid/view/MotionEvent;)V

    const/4 v5, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 176
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dragging:Z

    if-nez v0, :cond_0

    .line 233
    :goto_0
    return v1

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 180
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 181
    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_1
    move v1, v2

    .line 233
    goto :goto_0

    .line 184
    :pswitch_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 185
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->initialTouchPos:F

    sub-float v1, v0, v1

    .line 187
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    iget-object v3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-interface {v0, v3}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v3, v0

    .line 189
    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr v0, v3

    .line 190
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, v3

    if-ltz v4, :cond_4

    .line 191
    cmpl-float v1, v1, v5

    if-lez v1, :cond_3

    .line 197
    :goto_2
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 198
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->canCurrViewBeDismissed:Z

    if-eqz v0, :cond_2

    .line 199
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->getAlphaForOffset(Landroid/view/View;)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 201
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->invalidateGlobalRegion(Landroid/view/View;)V

    goto :goto_1

    .line 191
    :cond_3
    neg-float v0, v0

    goto :goto_2

    .line 193
    :cond_4
    div-float/2addr v1, v3

    float-to-double v4, v1

    const-wide v6, 0x3ff921fb54442d18L    # 1.5707963267948966

    mul-double/2addr v4, v6

    .line 194
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v1, v4

    mul-float/2addr v0, v1

    goto :goto_2

    .line 206
    :pswitch_1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 207
    const/high16 v0, 0x44fa0000    # 2000.0f

    iget v3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->densityScale:F

    mul-float/2addr v0, v3

    .line 208
    iget-object v3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    invoke-virtual {v3, v4, v0}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 209
    const/high16 v0, 0x42c80000    # 100.0f

    iget v3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->densityScale:F

    mul-float/2addr v3, v0

    .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v4

    .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v6

    .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    .line 215
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v8, v0

    const-wide v10, 0x3fd999999999999aL    # 0.4

    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    .line 216
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-double v12, v0

    mul-double/2addr v10, v12

    cmpl-double v0, v8, v10

    if-lez v0, :cond_7

    move v0, v2

    .line 217
    :goto_3
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v3, v7, v3

    if-lez v3, :cond_a

    .line 218
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v3, v3, v6

    if-lez v3, :cond_a

    cmpl-float v3, v4, v5

    if-lez v3, :cond_8

    move v3, v2

    :goto_4
    iget-object v6, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currAnimView:Landroid/view/View;

    .line 219
    invoke-virtual {v6}, Landroid/view/View;->getTranslationX()F

    move-result v6

    cmpl-float v6, v6, v5

    if-lez v6, :cond_9

    move v6, v2

    :goto_5
    if-ne v3, v6, :cond_a

    move v3, v2

    .line 221
    :goto_6
    iget-object v6, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    iget-object v7, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-interface {v6, v7}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_6

    if-nez v3, :cond_5

    if-eqz v0, :cond_6

    :cond_5
    move v1, v2

    .line 224
    :cond_6
    if-eqz v1, :cond_c

    .line 225
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    if-eqz v3, :cond_b

    move v0, v4

    :goto_7
    invoke-virtual {p0, v1, v0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dismissChild(Landroid/view/View;F)V

    goto/16 :goto_1

    :cond_7
    move v0, v1

    .line 216
    goto :goto_3

    :cond_8
    move v3, v1

    .line 218
    goto :goto_4

    :cond_9
    move v6, v1

    .line 219
    goto :goto_5

    :cond_a
    move v3, v1

    goto :goto_6

    :cond_b
    move v0, v5

    .line 225
    goto :goto_7

    .line 227
    :cond_c
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->onDragCancelled(Landroid/view/View;)V

    .line 228
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->currView:Landroid/view/View;

    invoke-virtual {p0, v0, v4}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->snapChild(Landroid/view/View;F)V

    goto/16 :goto_1

    :cond_d
    move v0, v1

    goto/16 :goto_2

    .line 181
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public snapChild(Landroid/view/View;F)V
    .locals 6

    .prologue
    .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-interface {v0, p1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->getChildContentView(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 161
    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->callback:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    invoke-interface {v1, v0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->canChildBeDismissed(Landroid/view/View;)Z

    move-result v1

    .line 162
    const-string v2, "translationX"

    const/4 v3, 0x1

    new-array v3, v3, [F

    const/4 v4, 0x0

    const/4 v5, 0x0

    aput v5, v3, v4

    invoke-static {v0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 163
    const-wide/16 v4, 0x96

    invoke-virtual {v2, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 164
    new-instance v3, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$3;

    invoke-direct {v3, p0, v1, v0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$3;-><init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;ZLandroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 172
    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    .line 173
    return-void
.end method
