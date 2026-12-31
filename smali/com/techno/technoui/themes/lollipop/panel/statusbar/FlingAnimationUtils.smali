.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;
.super Ljava/lang/Object;
.source "FlingAnimationUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;,
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;,
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;
  }
.end annotation

.field private final static HIGH_VELOCITY_DP_PER_SECOND:F = 3000.0F

.field private final static LINEAR_OUT_FASTER_IN_X2:F = 0.5F

.field private final static LINEAR_OUT_FASTER_IN_Y2_MAX:F = 0.5F

.field private final static LINEAR_OUT_FASTER_IN_Y2_MIN:F = 0.4F

.field private final static LINEAR_OUT_SLOW_IN_START_GRADIENT:F = 2.857143F

.field private final static LINEAR_OUT_SLOW_IN_X2:F = 0.35F

.field private final static MIN_VELOCITY_DP_PER_SECOND:F = 250.0F

.field private mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;

.field private mFastOutLinearIn:Landroid/view/animation/Interpolator;

.field private mFastOutSlowIn:Landroid/view/animation/Interpolator;

.field private mHighVelocityPxPerSecond:F

.field private mLinearOutSlowIn:Landroid/view/animation/Interpolator;

.field private mMaxLengthSeconds:F

.field private mMinVelocityPxPerSecond:F

.method public constructor <init>(Landroid/content/Context;F)V
  .registers 7
  .prologue
    const/4 v3, 0
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 52
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
  .line 55
    iput p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMaxLengthSeconds:F
  .line 56
    new-instance v0, Landroid/view/animation/PathInterpolator;
    const v1, 1051931443
    const/high16 v2, 0x3f800000
    invoke-direct { v0, v3, v3, v1, v2 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mLinearOutSlowIn:Landroid/view/animation/Interpolator;
  .line 57
    const v0, 17563661
  .line 58
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mFastOutSlowIn:Landroid/view/animation/Interpolator;
  .line 59
    const v0, 17563663
  .line 60
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mFastOutLinearIn:Landroid/view/animation/Interpolator;
  .line 61
    const/high16 v0, 0x437a0000
  .line 62
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMinVelocityPxPerSecond:F
  .line 63
    const v0, 1161527296
  .line 64
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mHighVelocityPxPerSecond:F
  .line 65
    return-void
.end method

.method private calculateLinearOutFasterInY2(F)F
  .registers 6
  .prologue
    const/high16 v3, 0x3f800000
  .line 241
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMinVelocityPxPerSecond:F
    sub-float v0, p1, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mHighVelocityPxPerSecond:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMinVelocityPxPerSecond:F
    sub-float/2addr v1, v2
    div-float/2addr v0, v1
  .line 243
    const/4 v1, 0
    invoke-static { v3, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 244
    sub-float v1, v3, v0
    const v2, 1053609165
    mul-float/2addr v1, v2
    const/high16 v2, 0x3f000000
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    return v0
.end method

.method private getDismissingProperties(FFFF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
  .registers 13
  .prologue
    const/high16 v7, 0x3f000000
    const/4 v6, 0
  .line 202
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMaxLengthSeconds:F
    float-to-double v0, v0
    sub-float v2, p2, p1
  .line 203
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    div-float/2addr v2, p4
    float-to-double v2, v2
    const-wide v4, 4602678819172646912L
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float v1, v0
  .line 204
    sub-float v0, p2, p1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 205
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
  .line 206
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->calculateLinearOutFasterInY2(F)F
    move-result v0
  .line 208
    div-float v4, v0, v7
  .line 209
    new-instance v5, Landroid/view/animation/PathInterpolator;
    invoke-direct { v5, v6, v6, v7, v0 }, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V
  .line 210
    mul-float v0, v4, v2
    div-float/2addr v0, v3
  .line 211
    cmpg-float v4, v0, v1
    if-gtz v4, :L1
  .line 212
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    iput-object v5, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
  :L0
  .line 229
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    const/high16 v2, 0x447a0000
    mul-float/2addr v0, v2
    float-to-long v2, v0
    iput-wide v2, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->duration:J
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    return-object v0
  :L1
  .line 213
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMinVelocityPxPerSecond:F
    cmpl-float v0, v3, v0
    if-ltz v0, :L2
  .line 218
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;
    const/4 v4, 0
    invoke-direct { v0, v1, v3, v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;-><init>(FFFLcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$1;)V
  .line 220
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mLinearOutSlowIn:Landroid/view/animation/Interpolator;
    invoke-direct { v2, v0, v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;-><init>(Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;)V
  .line 222
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    iput-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    move v0, v1
  .line 223
    goto :L0
  :L2
  .line 227
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mFastOutLinearIn:Landroid/view/animation/Interpolator;
    iput-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    move v0, v1
    goto :L0
.end method

.method private getProperties(FFFF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
  .registers 10
  .prologue
  .line 134
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMaxLengthSeconds:F
    float-to-double v0, v0
    sub-float v2, p2, p1
  .line 135
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    div-float/2addr v2, p4
    float-to-double v2, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float v1, v0
  .line 136
    sub-float v0, p2, p1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 137
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
  .line 138
    const v0, 1077336942
    mul-float/2addr v0, v2
    div-float/2addr v0, v3
  .line 139
    cmpg-float v4, v0, v1
    if-gtz v4, :L1
  .line 140
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mLinearOutSlowIn:Landroid/view/animation/Interpolator;
    iput-object v2, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
  :L0
  .line 156
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    const/high16 v2, 0x447a0000
    mul-float/2addr v0, v2
    float-to-long v2, v0
    iput-wide v2, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->duration:J
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    return-object v0
  :L1
  .line 141
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMinVelocityPxPerSecond:F
    cmpl-float v0, v3, v0
    if-ltz v0, :L2
  .line 145
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;
    const/4 v4, 0
    invoke-direct { v0, v1, v3, v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$VelocityInterpolator;-><init>(FFFLcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$1;)V
  .line 147
    new-instance v2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mLinearOutSlowIn:Landroid/view/animation/Interpolator;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mLinearOutSlowIn:Landroid/view/animation/Interpolator;
    invoke-direct { v2, v0, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$InterpolatorInterpolator;-><init>(Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;)V
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    iput-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    move v0, v1
  .line 150
    goto :L0
  :L2
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mAnimatorProperties:Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mFastOutSlowIn:Landroid/view/animation/Interpolator;
    iput-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    move v0, v1
    goto :L0
.end method

.method public apply(Landroid/animation/Animator;FFF)V
  .registers 11
  .prologue
  .line 77
    sub-float v0, p3, p2
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->apply(Landroid/animation/Animator;FFFF)V
  .line 78
    return-void
.end method

.method public apply(Landroid/animation/Animator;FFFF)V
  .registers 10
  .prologue
  .line 107
    invoke-direct { p0, p2, p3, p4, p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->getProperties(FFFF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    move-result-object v0
  .line 109
    iget-wide v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->duration:J
    invoke-virtual { p1, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 110
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 111
    return-void
.end method

.method public apply(Landroid/view/ViewPropertyAnimator;FFF)V
  .registers 11
  .prologue
  .line 91
    sub-float v0, p3, p2
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->apply(Landroid/view/ViewPropertyAnimator;FFFF)V
  .line 92
    return-void
.end method

.method public apply(Landroid/view/ViewPropertyAnimator;FFFF)V
  .registers 10
  .prologue
  .line 126
    invoke-direct { p0, p2, p3, p4, p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->getProperties(FFFF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    move-result-object v0
  .line 128
    iget-wide v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->duration:J
    invoke-virtual { p1, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 129
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { p1, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 130
    return-void
.end method

.method public applyDismissing(Landroid/animation/Animator;FFFF)V
  .registers 10
  .prologue
  .line 174
    invoke-direct { p0, p2, p3, p4, p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->getDismissingProperties(FFFF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    move-result-object v0
  .line 176
    iget-wide v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->duration:J
    invoke-virtual { p1, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 177
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 178
    return-void
.end method

.method public applyDismissing(Landroid/view/ViewPropertyAnimator;FFFF)V
  .registers 10
  .prologue
  .line 194
    invoke-direct { p0, p2, p3, p4, p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->getDismissingProperties(FFFF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;
    move-result-object v0
  .line 196
    iget-wide v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->duration:J
    invoke-virtual { p1, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 197
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils$AnimatorProperties;->interpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { p1, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 198
    return-void
.end method

.method public getMinVelocityPxPerSecond()F
  .registers 2
  .prologue
  .line 251
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/FlingAnimationUtils;->mMinVelocityPxPerSecond:F
    return v0
.end method
