.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;
.super Ljava/lang/Object;
.source "KeyguardClockPositionAlgorithm51.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;
  }
.end annotation

.field private final static CLOCK_ADJ_TOP_PADDING_MULTIPLIER_MAX:F = 3.2F

.field private final static CLOCK_ADJ_TOP_PADDING_MULTIPLIER_MIN:F = 1.4F

.field private final static CLOCK_RUBBERBAND_FACTOR_MAX:F = 0.8F

.field private final static CLOCK_RUBBERBAND_FACTOR_MIN:F = 0.08F

.field private final static CLOCK_SCALE_FADE_END:F = 0.75F

.field private final static CLOCK_SCALE_FADE_END_NO_NOTIFS:F = 0.5F

.field private final static CLOCK_SCALE_FADE_START:F = 0.95F

.field private final static SLOW_DOWN_FACTOR:F = 0.4F

.field private final static sSlowDownInterpolator:Landroid/view/animation/PathInterpolator;

.field private mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;

.field private mClockNotificationsMarginMax:I

.field private mClockNotificationsMarginMin:I

.field private mClockYFractionMax:F

.field private mClockYFractionMin:F

.field private mDensity:F

.field private mEmptyDragAmount:F

.field private mExpandedHeight:F

.field private mHeight:I

.field private mKeyguardStatusHeight:I

.field private mMaxKeyguardNotifications:I

.field private mMaxPanelHeight:I

.field private mMoreCardNotificationAmount:F

.field private mNotificationCount:I

.method static constructor <clinit>()V
  .registers 7
  .prologue
    const/4 v1, 0
    const/high16 v4, 0x3f800000
  .line 63
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 64
    invoke-virtual { v0, v1, v1 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 65
    const v1, 1050253722
    const/high16 v2, 0x3f600000
    const v3, 1058642330
    move v5, v4
    move v6, v4
    invoke-virtual/range { v0 .. v6 }, Landroid/graphics/Path;->cubicTo(FFFFFF)V
  .line 66
    new-instance v1, Landroid/view/animation/PathInterpolator;
    invoke-direct { v1, v0 }, Landroid/view/animation/PathInterpolator;-><init>(Landroid/graphics/Path;)V
    sput-object v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->sSlowDownInterpolator:Landroid/view/animation/PathInterpolator;
  .line 67
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 69
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;
    return-void
.end method

.method private getClockAlpha(F)F
  .registers 6
  .prologue
    const/4 v3, 0
  .line 169
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getNotificationAmountT()F
    move-result v0
    cmpl-float v0, v0, v3
    if-nez v0, :L1
  .line 170
    const/high16 v0, 0x3f000000
  :L0
  .line 172
    sub-float v1, p1, v0
    const v2, 1064514355
    sub-float v0, v2, v0
    div-float v0, v1, v0
  .line 174
    const/high16 v1, 0x3f800000
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
  :L1
  .line 171
    const/high16 v0, 0x3f400000
    goto :L0
.end method

.method private getClockNotificationsPadding()I
  .registers 4
  .prologue
    const/high16 v2, 0x3f800000
  .line 126
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getNotificationAmountT()F
    move-result v0
  .line 127
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 128
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockNotificationsMarginMin:I
    int-to-float v1, v1
    mul-float/2addr v1, v0
    sub-float v0, v2, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockNotificationsMarginMax:I
    int-to-float v2, v2
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private getClockScale(III)F
  .registers 10
  .prologue
    const/high16 v4, 0x3f800000
    const/4 v3, 0
  .line 115
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getNotificationAmountT()F
    move-result v0
    cmpl-float v0, v0, v3
    if-nez v0, :L1
    const/high16 v0, 0x40c00000
  :L0
  .line 116
    int-to-float v1, p2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mKeyguardStatusHeight:I
    int-to-float v2, v2
    mul-float/2addr v0, v2
    sub-float v0, v1, v0
  .line 117
    int-to-float v1, p1
    sub-float/2addr v1, v0
  .line 118
    int-to-float v2, p3
    sub-float v0, v2, v0
    div-float v0, v1, v0
  .line 119
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;
    invoke-virtual { v1, v0 }, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F
    move-result v0
  .line 121
    float-to-double v0, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mEmptyDragAmount:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mDensity:F
    div-float/2addr v2, v3
    const/high16 v3, 0x43960000
    div-float/2addr v2, v3
    add-float/2addr v2, v4
    float-to-double v2, v2
    const-wide v4, 4599075939685498880L
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float v0, v0
  .line 122
    return v0
  :L1
  .line 115
    const/high16 v0, 0x40a00000
    goto :L0
.end method

.method private getClockY()I
  .registers 3
  .prologue
  .line 138
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockYFraction()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mHeight:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private getClockYExpansionAdjustment()F
  .registers 4
  .prologue
  .line 142
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockYExpansionRubberbandFactor()F
    move-result v0
  .line 143
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMaxPanelHeight:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mExpandedHeight:F
    sub-float/2addr v1, v2
    mul-float/2addr v1, v0
  .line 144
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMaxPanelHeight:I
    int-to-float v0, v0
    div-float v0, v1, v0
  .line 145
    sget-object v2, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->sSlowDownInterpolator:Landroid/view/animation/PathInterpolator;
    invoke-virtual { v2, v0 }, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F
    move-result v0
    neg-float v0, v0
    const v2, 1053609165
    mul-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMaxPanelHeight:I
    int-to-float v2, v2
    mul-float/2addr v0, v2
  .line 147
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mNotificationCount:I
    if-nez v2, :L0
  .line 148
    const/high16 v2, 0xc0000000
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    const/high16 v1, 0x40400000
    div-float/2addr v0, v1
  :L0
  .line 150
    return v0
.end method

.method private getClockYExpansionRubberbandFactor()F
  .registers 6
  .prologue
    const/high16 v4, 0x3f800000
  .line 155
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getNotificationAmountT()F
    move-result v0
  .line 156
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 157
    float-to-double v0, v0
    const-wide v2, 4599075939685498880L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
  .line 158
    sub-float v1, v4, v0
    const v2, 1061997773
    mul-float/2addr v1, v2
    const v2, 1034147594
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getClockYFraction()F
  .registers 4
  .prologue
    const/high16 v1, 0x3f800000
  .line 132
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getNotificationAmountT()F
    move-result v0
  .line 133
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 134
    sub-float/2addr v1, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockYFractionMax:F
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockYFractionMin:F
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getNotificationAmountT()F
  .registers 4
  .prologue
  .line 181
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mNotificationCount:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMaxKeyguardNotifications:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMoreCardNotificationAmount:F
    add-float/2addr v1, v2
    div-float/2addr v0, v1
    return v0
.end method

.method private getTopPaddingAdjMultiplier()F
  .registers 4
  .prologue
    const/high16 v1, 0x3f800000
  .line 162
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getNotificationAmountT()F
    move-result v0
  .line 163
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 164
    sub-float/2addr v1, v0
    const v2, 1068708659
    mul-float/2addr v1, v2
    const v2, 1078774989
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    return v0
.end method

.method public loadDimens(Landroid/content/res/Resources;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 75
    const-string v0, "keyguard_clock_notifications_margin_min"
  .line 76
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v0
  .line 75
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockNotificationsMarginMin:I
  .line 77
    const-string v0, "keyguard_clock_notifications_margin_max"
  .line 78
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v0
  .line 77
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockNotificationsMarginMax:I
  .line 79
    const-string v0, "keyguard_clock_y_fraction_min"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->fraction(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0, v1, v1 }, Landroid/content/res/Resources;->getFraction(III)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockYFractionMin:F
  .line 80
    const-string v0, "keyguard_clock_y_fraction_max"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->fraction(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0, v1, v1 }, Landroid/content/res/Resources;->getFraction(III)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mClockYFractionMax:F
  .line 81
    const-string v0, "notification_summary_height"
  .line 82
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    int-to-float v0, v0
    const-string v1, "notification_min_height"
  .line 83
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p1, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMoreCardNotificationAmount:F
  .line 84
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mDensity:F
  .line 85
    return-void
.end method

.method public run(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;)V
  .registers 6
  .prologue
  .line 99
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockY()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mKeyguardStatusHeight:I
    div-int/lit8 v1, v1, 2
    sub-int/2addr v0, v1
  .line 100
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockYExpansionAdjustment()F
    move-result v1
  .line 101
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getTopPaddingAdjMultiplier()F
    move-result v2
  .line 102
    mul-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->stackScrollerPaddingAdjustment:I
  .line 103
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockNotificationsPadding()I
    move-result v1
    iget v2, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->stackScrollerPaddingAdjustment:I
    add-int/2addr v1, v2
  .line 105
    add-int/2addr v1, v0
  .line 106
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockY:I
  .line 107
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mKeyguardStatusHeight:I
    add-int/2addr v1, v2
    iput v1, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->stackScrollerPadding:I
  .line 108
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->stackScrollerPadding:I
    iget v2, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockY:I
  .line 110
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockNotificationsPadding()I
    move-result v3
    add-int/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mKeyguardStatusHeight:I
    add-int/2addr v0, v3
  .line 108
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockScale(III)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockScale:F
  .line 111
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockScale:F
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->getClockAlpha(F)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51$Result;->clockAlpha:F
  .line 112
    return-void
.end method

.method public setup(IIFIIIF)V
  .registers 8
  .prologue
  .line 89
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMaxKeyguardNotifications:I
  .line 90
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mMaxPanelHeight:I
  .line 91
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mExpandedHeight:F
  .line 92
    iput p4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mNotificationCount:I
  .line 93
    iput p5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mHeight:I
  .line 94
    iput p6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mKeyguardStatusHeight:I
  .line 95
    iput p7, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardClockPositionAlgorithm51;->mEmptyDragAmount:F
  .line 96
    return-void
.end method
