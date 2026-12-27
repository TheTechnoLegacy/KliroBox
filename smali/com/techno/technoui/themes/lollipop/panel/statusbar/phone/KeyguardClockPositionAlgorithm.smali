.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;
.super Ljava/lang/Object;
.source "KeyguardClockPositionAlgorithm.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;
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
  .line 64
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 65
    invoke-virtual { v0, v1, v1 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 66
    const v1, 1050253722
    const/high16 v2, 0x3f600000
    const v3, 1058642330
    move v5, v4
    move v6, v4
    invoke-virtual/range { v0 .. v6 }, Landroid/graphics/Path;->cubicTo(FFFFFF)V
  .line 67
    new-instance v1, Landroid/view/animation/PathInterpolator;
    invoke-direct { v1, v0 }, Landroid/view/animation/PathInterpolator;-><init>(Landroid/graphics/Path;)V
    sput-object v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->sSlowDownInterpolator:Landroid/view/animation/PathInterpolator;
  .line 68
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 70
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;
    return-void
.end method

.method private getClockAlpha(F)F
  .registers 6
  .prologue
    const/4 v3, 0
  .line 170
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getNotificationAmountT()F
    move-result v0
    cmpl-float v0, v0, v3
    if-nez v0, :L1
  .line 171
    const/high16 v0, 0x3f000000
  :L0
  .line 173
    sub-float v1, p1, v0
    const v2, 1064514355
    sub-float v0, v2, v0
    div-float v0, v1, v0
  .line 175
    const/high16 v1, 0x3f800000
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
  :L1
  .line 172
    const/high16 v0, 0x3f400000
    goto :L0
.end method

.method private getClockNotificationsPadding()I
  .registers 4
  .prologue
    const/high16 v2, 0x3f800000
  .line 127
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getNotificationAmountT()F
    move-result v0
  .line 128
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 129
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockNotificationsMarginMin:I
    int-to-float v1, v1
    mul-float/2addr v1, v0
    sub-float v0, v2, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockNotificationsMarginMax:I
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
  .line 116
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getNotificationAmountT()F
    move-result v0
    cmpl-float v0, v0, v3
    if-nez v0, :L1
    const/high16 v0, 0x40c00000
  :L0
  .line 117
    int-to-float v1, p2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mKeyguardStatusHeight:I
    int-to-float v2, v2
    mul-float/2addr v0, v2
    sub-float v0, v1, v0
  .line 118
    int-to-float v1, p1
    sub-float/2addr v1, v0
  .line 119
    int-to-float v2, p3
    sub-float v0, v2, v0
    div-float v0, v1, v0
  .line 120
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 121
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mAccelerateInterpolator:Landroid/view/animation/AccelerateInterpolator;
    invoke-virtual { v1, v0 }, Landroid/view/animation/AccelerateInterpolator;->getInterpolation(F)F
    move-result v0
  .line 122
    float-to-double v0, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mEmptyDragAmount:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mDensity:F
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
  .line 123
    return v0
  :L1
  .line 116
    const/high16 v0, 0x40a00000
    goto :L0
.end method

.method private getClockY()I
  .registers 3
  .prologue
  .line 139
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockYFraction()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mHeight:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private getClockYExpansionAdjustment()F
  .registers 4
  .prologue
  .line 143
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockYExpansionRubberbandFactor()F
    move-result v0
  .line 144
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMaxPanelHeight:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mExpandedHeight:F
    sub-float/2addr v1, v2
    mul-float/2addr v1, v0
  .line 145
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMaxPanelHeight:I
    int-to-float v0, v0
    div-float v0, v1, v0
  .line 146
    sget-object v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->sSlowDownInterpolator:Landroid/view/animation/PathInterpolator;
    invoke-virtual { v2, v0 }, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F
    move-result v0
    neg-float v0, v0
    const v2, 1053609165
    mul-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMaxPanelHeight:I
    int-to-float v2, v2
    mul-float/2addr v0, v2
  .line 148
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mNotificationCount:I
    if-nez v2, :L0
  .line 149
    const/high16 v2, 0xc0000000
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    const/high16 v1, 0x40400000
    div-float/2addr v0, v1
  :L0
  .line 151
    return v0
.end method

.method private getClockYExpansionRubberbandFactor()F
  .registers 6
  .prologue
    const/high16 v4, 0x3f800000
  .line 156
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getNotificationAmountT()F
    move-result v0
  .line 157
    invoke-static { v0, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 158
    float-to-double v0, v0
    const-wide v2, 4599075939685498880L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
  .line 159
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
  .line 133
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getNotificationAmountT()F
    move-result v0
  .line 134
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 135
    sub-float/2addr v1, v0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockYFractionMax:F
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockYFractionMin:F
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getNotificationAmountT()F
  .registers 4
  .prologue
  .line 182
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mNotificationCount:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMaxKeyguardNotifications:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMoreCardNotificationAmount:F
    add-float/2addr v1, v2
    div-float/2addr v0, v1
    return v0
.end method

.method private getTopPaddingAdjMultiplier()F
  .registers 4
  .prologue
    const/high16 v1, 0x3f800000
  .line 163
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getNotificationAmountT()F
    move-result v0
  .line 164
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 165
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
  .line 76
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->keyguard_clock_notifications_margin_min:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockNotificationsMarginMin:I
  .line 78
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->keyguard_clock_notifications_margin_max:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockNotificationsMarginMax:I
  .line 80
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$fraction;->keyguard_clock_y_fraction_min:I
    invoke-virtual { p1, v0, v1, v1 }, Landroid/content/res/Resources;->getFraction(III)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockYFractionMin:F
  .line 81
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$fraction;->keyguard_clock_y_fraction_max:I
    invoke-virtual { p1, v0, v1, v1 }, Landroid/content/res/Resources;->getFraction(III)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mClockYFractionMax:F
  .line 82
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_summary_height:I
  .line 83
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    int-to-float v0, v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->notification_min_height:I
  .line 84
    invoke-virtual { p1, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMoreCardNotificationAmount:F
  .line 85
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mDensity:F
  .line 86
    return-void
.end method

.method public run(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;)V
  .registers 6
  .prologue
  .line 100
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockY()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mKeyguardStatusHeight:I
    div-int/lit8 v1, v1, 2
    sub-int/2addr v0, v1
  .line 101
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockYExpansionAdjustment()F
    move-result v1
  .line 102
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getTopPaddingAdjMultiplier()F
    move-result v2
  .line 103
    mul-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPaddingAdjustment:I
  .line 104
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockNotificationsPadding()I
    move-result v1
    iget v2, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPaddingAdjustment:I
    add-int/2addr v1, v2
  .line 106
    add-int/2addr v1, v0
  .line 107
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockY:I
  .line 108
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mKeyguardStatusHeight:I
    add-int/2addr v1, v2
    iput v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPadding:I
  .line 109
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->stackScrollerPadding:I
    iget v2, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockY:I
  .line 111
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockNotificationsPadding()I
    move-result v3
    add-int/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mKeyguardStatusHeight:I
    add-int/2addr v0, v3
  .line 109
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockScale(III)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockScale:F
  .line 112
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockScale:F
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->getClockAlpha(F)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm$Result;->clockAlpha:F
  .line 113
    return-void
.end method

.method public setup(IIFIIIF)V
  .registers 8
  .prologue
  .line 90
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMaxKeyguardNotifications:I
  .line 91
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mMaxPanelHeight:I
  .line 92
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mExpandedHeight:F
  .line 93
    iput p4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mNotificationCount:I
  .line 94
    iput p5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mHeight:I
  .line 95
    iput p6, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mKeyguardStatusHeight:I
  .line 96
    iput p7, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardClockPositionAlgorithm;->mEmptyDragAmount:F
  .line 97
    return-void
.end method
