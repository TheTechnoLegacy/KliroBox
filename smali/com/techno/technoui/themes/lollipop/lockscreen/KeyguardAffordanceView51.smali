.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
.super Landroid/widget/ImageView;
.source "KeyguardAffordanceView51.java"

.field private final static CIRCLE_APPEAR_DURATION:J = 80L

.field private final static CIRCLE_DISAPPEAR_MAX_DURATION:J = 200L

.field public final static MAX_ICON_SCALE_AMOUNT:F = 1.5F

.field public final static MIN_ICON_SCALE_AMOUNT:F = 0.8F

.field private final static NORMAL_ANIMATION_DURATION:J = 200L

.field private mAlphaAnimator:Landroid/animation/ValueAnimator;

.field private mAlphaEndListener:Landroid/animation/AnimatorListenerAdapter;

.field private final mAppearInterpolator:Landroid/view/animation/Interpolator;

.field private mArrowAlpha:F

.field private mArrowAnimator:Landroid/animation/ValueAnimator;

.field private final mArrowDrawable:Landroid/graphics/drawable/Drawable;

.field private mArrowEndListener:Landroid/animation/AnimatorListenerAdapter;

.field private mCenterX:I

.field private mCenterY:I

.field private mCircleAnimator:Landroid/animation/ValueAnimator;

.field private mCircleColor:I

.field private mCircleEndListener:Landroid/animation/AnimatorListenerAdapter;

.field private final mCirclePaint:Landroid/graphics/Paint;

.field private mCircleRadius:F

.field private mCircleStartRadius:F

.field private mCircleStartValue:F

.field private mCircleWillBeHidden:Z

.field private mClipEndListener:Landroid/animation/AnimatorListenerAdapter;

.field private final mColorInterpolator:Landroid/animation/ArgbEvaluator;

.field private final mDisappearInterpolator:Landroid/view/animation/Interpolator;

.field private final mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;

.field private final mHintChevronPadding:I

.field private mImageScale:F

.field private final mInverseColor:I

.field private mIsLeft:Z

.field private mMaxCircleSize:F

.field private final mMinBackgroundRadius:I

.field private final mNormalColor:I

.field private mPreviewClipper:Landroid/animation/Animator;

.field private mPreviewView:Landroid/view/View;

.field private mScaleAnimator:Landroid/animation/ValueAnimator;

.field private mScaleEndListener:Landroid/animation/AnimatorListenerAdapter;

.field private mTempPoint:[I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 109
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 110
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 113
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 114
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 117
    const/4 v0, 0
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 118
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 9
  .prologue
    const/4 v3, 0
    const/4 v2, -1
  .line 122
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 68
    const/4 v0, 2
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mTempPoint:[I
  .line 72
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
  .line 77
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$1;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mClipEndListener:Landroid/animation/AnimatorListenerAdapter;
  .line 83
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$2;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleEndListener:Landroid/animation/AnimatorListenerAdapter;
  .line 89
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$3;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mScaleEndListener:Landroid/animation/AnimatorListenerAdapter;
  .line 95
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$4;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAlphaEndListener:Landroid/animation/AnimatorListenerAdapter;
  .line 101
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$5;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowEndListener:Landroid/animation/AnimatorListenerAdapter;
  .line 123
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCirclePaint:Landroid/graphics/Paint;
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCirclePaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 125
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleColor:I
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCirclePaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 128
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mNormalColor:I
  .line 129
    const/high16 v0, 0xff000000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mInverseColor:I
  .line 130
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "keyguard_affordance_min_background_radius"
  .line 131
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
  .line 130
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMinBackgroundRadius:I
  .line 132
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "hint_chevron_circle_padding"
  .line 133
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->dimen(Ljava/lang/String;)I
    move-result v1
  .line 132
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mHintChevronPadding:I
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563662
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
  .line 136
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563663
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
  .line 138
    new-instance v0, Landroid/animation/ArgbEvaluator;
    invoke-direct { v0 }, Landroid/animation/ArgbEvaluator;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mColorInterpolator:Landroid/animation/ArgbEvaluator;
  .line 139
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getContext()Landroid/content/Context;
    move-result-object v1
    const v2, 1050253722
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;-><init>(Landroid/content/Context;F)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
  .line 140
    const-string v0, "ic_chevron_left"
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/K51;->drawable(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
  .line 142
    invoke-virtual { v2 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 141
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 143
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/animation/Animator;)Landroid/animation/Animator;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    return-object p1
.end method

.method static synthetic access$102(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mScaleAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$302(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAlphaAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAnimator:Landroid/animation/ValueAnimator;
    return-object p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)Landroid/view/View;
  .registers 2
  .prologue
  .line 41
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)F
  .registers 2
  .prologue
  .line 41
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .registers 1
  .prologue
  .line 41
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->updateIconColor()V
    return-void
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)F
  .registers 2
  .prologue
  .line 41
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mImageScale:F
    return p1
.end method

.method static synthetic access$902(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;F)F
  .registers 2
  .prologue
  .line 41
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
    return p1
.end method

.method private cancelAnimator(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 344
    if-eqz p1, :L0
  .line 345
    invoke-virtual { p1 }, Landroid/animation/Animator;->cancel()V
  :L0
  .line 347
    return-void
.end method

.method private drawArrow(Landroid/graphics/Canvas;)V
  .registers 5
  .prologue
  .line 171
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L1
  .line 172
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 173
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterX:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterY:I
    int-to-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 174
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mIsLeft:Z
    if-eqz v0, :L0
  .line 175
    const/high16 v0, 0xbf800000
    const/high16 v1, 0x3f800000
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->scale(FF)V
  :L0
  .line 177
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    neg-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mHintChevronPadding:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
  .line 178
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    sub-float/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
  .line 179
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    neg-int v1, v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
  .line 177
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
    const/high16 v2, 0x437f0000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 182
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L1
  .line 184
    return-void
.end method

.method private drawBackgroundCircle(Landroid/graphics/Canvas;)V
  .registers 6
  .prologue
  .line 195
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 196
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->updateCircleColor()V
  .line 197
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterX:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterY:I
    int-to-float v1, v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCirclePaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L0
  .line 199
    return-void
.end method

.method private getAnimatorToRadius(F)Landroid/animation/ValueAnimator;
  .registers 6
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 327
    const/4 v2, 2
    new-array v2, v2, [F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    aput v3, v2, v1
    aput p1, v2, v0
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v2
  .line 328
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
  .line 329
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    iput v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleStartValue:F
  .line 330
    const/4 v3, 0
    cmpl-float v3, p1, v3
    if-nez v3, :L1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleWillBeHidden:Z
  .line 331
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$8;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 340
    return-object v2
  :L1
    move v0, v1
  .line 330
    goto :L0
.end method

.method private getEndListener(Ljava/lang/Runnable;)Landroid/animation/Animator$AnimatorListener;
  .registers 3
  .prologue
  .line 450
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$11;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$11;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Ljava/lang/Runnable;)V
    return-object v0
.end method

.method private getMaxCircleSize()F
  .registers 5
  .prologue
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mTempPoint:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getLocationInWindow([I)V
  .line 245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getRootView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
  .line 246
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mTempPoint:[I
    const/4 v2, 0
    aget v1, v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterX:I
    add-int/2addr v1, v2
    int-to-float v1, v1
  .line 247
    sub-float/2addr v0, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  .line 248
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mTempPoint:[I
    const/4 v2, 1
    aget v1, v1, v2
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterY:I
    add-int/2addr v1, v2
    int-to-float v1, v1
  .line 249
    float-to-double v2, v0
    float-to-double v0, v1
    invoke-static { v2, v3, v0, v1 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method private setCircleRadius(FZZ)V
  .registers 12
  .prologue
    const/4 v3, 0
    const/4 v1, 1
    const/4 v4, 0
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleWillBeHidden:Z
    if-nez v0, :L1
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L6
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L6
  :L1
    move v0, v1
  :L2
  .line 270
    cmpl-float v2, p1, v3
    if-nez v2, :L7
    move v2, v1
  :L3
  .line 271
    if-eq v0, v2, :L8
    if-nez p3, :L8
    move v0, v1
  :L4
  .line 272
    if-nez v0, :L10
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L9
  .line 274
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
  .line 275
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->updateIconColor()V
  .line 276
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->invalidate()V
  .line 277
    if-eqz v2, :L5
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    if-eqz v0, :L5
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L5
  .line 324
    return-void
  :L6
    move v0, v4
  .line 268
    goto :L2
  :L7
    move v2, v4
  .line 270
    goto :L3
  :L8
    move v0, v4
  .line 271
    goto :L4
  :L9
  .line 282
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleWillBeHidden:Z
    if-nez v0, :L5
  .line 285
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMinBackgroundRadius:I
    int-to-float v0, v0
    sub-float v0, p1, v0
  .line 286
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v2
  .line 287
    aget-object v2, v2, v4
    const/4 v3, 2
    new-array v3, v3, [F
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleStartValue:F
    add-float/2addr v0, v5
    aput v0, v3, v4
    aput p1, v3, v1
    invoke-virtual { v2, v3 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 288
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setCurrentPlayTime(J)V
    goto :L5
  :L10
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 293
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getAnimatorToRadius(F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 294
    cmpl-float v0, p1, v3
    if-nez v0, :L13
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
  :L11
  .line 297
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 298
    const-wide/16 v2, 250
  .line 299
    if-nez p2, :L12
  .line 300
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    sub-float/2addr v2, p1
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMinBackgroundRadius:I
    int-to-float v3, v3
    div-float/2addr v2, v3
  .line 302
    const/high16 v3, 0x42a00000
    mul-float/2addr v2, v3
    float-to-long v2, v2
  .line 303
    const-wide/16 v6, 200
    invoke-static { v2, v3, v6, v7 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v2
  :L12
  .line 305
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 306
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
  .line 307
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    if-eqz v1, :L5
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v1
    if-nez v1, :L5
  .line 308
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroid/view/View;->setVisibility(I)V
  .line 309
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
  .line 310
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getLeft()I
    move-result v4
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterX:I
    add-int/2addr v4, v5
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getTop()I
    move-result v5
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterY:I
    add-int/2addr v5, v6
    iget v6, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
  .line 309
    invoke-static { v1, v4, v5, v6, p1 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
  .line 312
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    invoke-virtual { v1, v0 }, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 313
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    invoke-virtual { v0, v2, v3 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 314
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mClipEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 315
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$7;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$7;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
    goto/16 :L5
  :L13
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
    goto :L11
.end method

.method private updateCircleColor()V
  .registers 6
  .prologue
    const/high16 v4, 0x3f800000
    const/4 v3, 0
    const/high16 v2, 0x3f000000
  .line 202
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMinBackgroundRadius:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMinBackgroundRadius:I
    int-to-float v1, v1
    mul-float/2addr v1, v2
    div-float/2addr v0, v1
    invoke-static { v4, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    mul-float/2addr v0, v2
    add-float/2addr v0, v2
  .line 204
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    if-eqz v1, :L0
  .line 205
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleStartRadius:F
    sub-float/2addr v1, v2
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMaxCircleSize:F
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleStartRadius:F
    sub-float/2addr v2, v3
    div-float/2addr v1, v2
    sub-float v1, v4, v1
  .line 207
    mul-float/2addr v0, v1
  :L0
  .line 209
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleColor:I
    invoke-static { v1 }, Landroid/graphics/Color;->alpha(I)I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleColor:I
  .line 210
    invoke-static { v1 }, Landroid/graphics/Color;->red(I)I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleColor:I
  .line 211
    invoke-static { v2 }, Landroid/graphics/Color;->green(I)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleColor:I
    invoke-static { v3 }, Landroid/graphics/Color;->blue(I)I
    move-result v3
  .line 209
    invoke-static { v0, v1, v2, v3 }, Landroid/graphics/Color;->argb(IIII)I
    move-result v0
  .line 212
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCirclePaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 213
    return-void
.end method

.method private updateIconColor()V
  .registers 6
  .prologue
  .line 187
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 188
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMinBackgroundRadius:I
    int-to-float v2, v2
    div-float/2addr v0, v2
  .line 189
    const/high16 v2, 0x3f800000
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 190
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mColorInterpolator:Landroid/animation/ArgbEvaluator;
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mNormalColor:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mInverseColor:I
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v2, v0, v3, v4 }, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 191
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v1, v0, v2 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 192
    return-void
.end method

.method public finishAnimation(FLjava/lang/Runnable;)V
  .registers 9
  .prologue
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 217
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 218
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleStartRadius:F
  .line 219
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getMaxCircleSize()F
    move-result v3
  .line 220
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getAnimatorToRadius(F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 221
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    move v4, p1
    move v5, v3
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;->applyDismissing(Landroid/animation/Animator;FFFF)V
  .line 223
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$6;
    invoke-direct { v0, p0, p2 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$6;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Ljava/lang/Runnable;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 229
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
  .line 230
    const/4 v0, 0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZ)V
  .line 231
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    if-eqz v0, :L0
  .line 232
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 233
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
  .line 234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getLeft()I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterX:I
    add-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getTop()I
    move-result v2
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterY:I
    add-int/2addr v2, v4
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
  .line 233
    invoke-static { v0, v1, v2, v4, v3 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
  .line 236
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mFlingAnimationUtils:Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    move v4, p1
    move v5, v3
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/lollipop/lockscreen/FlingAnimationUtils51;->applyDismissing(Landroid/animation/Animator;FFFF)V
  .line 238
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mClipEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v0, v1 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewClipper:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
  :L0
  .line 241
    return-void
.end method

.method public getCircleRadius()F
  .registers 2
  .prologue
  .line 467
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleRadius:F
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 6
  .prologue
  .line 155
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->drawBackgroundCircle(Landroid/graphics/Canvas;)V
  .line 156
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->drawArrow(Landroid/graphics/Canvas;)V
  .line 157
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 158
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mImageScale:F
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mImageScale:F
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getWidth()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getHeight()I
    move-result v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->scale(FFFF)V
  .line 159
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V
  .line 160
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 161
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 7
  .prologue
  .line 147
    invoke-super/range { p0 .. p5 }, Landroid/widget/ImageView;->onLayout(ZIIII)V
  .line 148
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterX:I
  .line 149
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 2
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCenterY:I
  .line 150
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getMaxCircleSize()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mMaxCircleSize:F
  .line 151
    return-void
.end method

.method public performClick()Z
  .registers 2
  .prologue
  .line 502
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->isClickable()Z
    move-result v0
    if-eqz v0, :L1
  .line 503
    invoke-super { p0 }, Landroid/widget/ImageView;->performClick()Z
    move-result v0
  :L0
  .line 505
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public setCircleRadius(F)V
  .registers 3
  .prologue
    const/4 v0, 0
  .line 253
    invoke-direct { p0, p1, v0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setCircleRadius(FZZ)V
  .line 254
    return-void
.end method

.method public setCircleRadius(FZ)V
  .registers 4
  .prologue
  .line 257
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setCircleRadius(FZZ)V
  .line 258
    return-void
.end method

.method public setCircleRadiusWithoutAnimation(F)V
  .registers 4
  .prologue
  .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mCircleAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 262
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setCircleRadius(FZZ)V
  .line 263
    return-void
.end method

.method public setImageAlpha(FZ)V
  .registers 11
  .prologue
    const/4 v6, 0
  .line 397
    const-wide/16 v4, -1
    move-object v1, p0
    move v2, p1
    move v3, p2
    move-object v7, v6
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 398
    return-void
.end method

.method public setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .registers 14
  .prologue
    const/high16 v6, 0x437f0000
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAlphaAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 412
    mul-float v0, p1, v6
    float-to-int v1, v0
  .line 413
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 414
    if-nez p2, :L2
  .line 415
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L0
  .line 416
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageAlpha(I)V
  :L1
  .line 447
    return-void
  :L2
  .line 418
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getImageAlpha()I
    move-result v2
  .line 419
    const/4 v3, 2
    new-array v3, v3, [I
    const/4 v4, 0
    aput v2, v3, v4
    const/4 v4, 1
    aput v1, v3, v4
    invoke-static { v3 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v3
  .line 420
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAlphaAnimator:Landroid/animation/ValueAnimator;
  .line 421
    new-instance v4, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;
    invoke-direct { v4, p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$10;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { v3, v4 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAlphaEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v3, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 430
    if-nez p5, :L7
  .line 431
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-nez v0, :L6
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
  :L3
  .line 435
    invoke-virtual { v3, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 436
    const-wide/16 v4, -1
    cmp-long v0, p3, v4
    if-nez v0, :L4
  .line 437
    sub-int v0, v2, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v6
  .line 438
    const/high16 v1, 0x3f800000
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 439
    const/high16 v1, 0x43480000
    mul-float/2addr v0, v1
    float-to-long p3, v0
  :L4
  .line 441
    invoke-virtual { v3, p3, p4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 442
    if-eqz p6, :L5
  .line 443
    invoke-direct { p0, p6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->getEndListener(Ljava/lang/Runnable;)Landroid/animation/Animator$AnimatorListener;
    move-result-object v0
    invoke-virtual { v3, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L5
  .line 445
    invoke-virtual { v3 }, Landroid/animation/ValueAnimator;->start()V
    goto :L1
  :L6
  .line 433
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
    goto :L3
  :L7
    move-object v0, p5
    goto :L3
.end method

.method public setImageScale(FZ)V
  .registers 10
  .prologue
  .line 350
    const-wide/16 v4, -1
    const/4 v6, 0
    move-object v1, p0
    move v2, p1
    move v3, p2
    invoke-virtual/range { v1 .. v6 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setImageScale(FZJLandroid/view/animation/Interpolator;)V
  .line 351
    return-void
.end method

.method public setImageScale(FZJLandroid/view/animation/Interpolator;)V
  .registers 11
  .prologue
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mScaleAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 365
    if-nez p2, :L1
  .line 366
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mImageScale:F
  .line 367
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->invalidate()V
  :L0
  .line 394
    return-void
  :L1
  .line 369
    const/4 v0, 2
    new-array v0, v0, [F
    const/4 v1, 0
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mImageScale:F
    aput v2, v0, v1
    const/4 v1, 1
    aput p1, v0, v1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 370
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mScaleAnimator:Landroid/animation/ValueAnimator;
  .line 371
    new-instance v0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$9;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$9;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 378
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mScaleEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 379
    if-nez p5, :L5
  .line 380
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-nez v0, :L4
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
  :L2
  .line 384
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 385
    const-wide/16 v2, -1
    cmp-long v0, p3, v2
    if-nez v0, :L3
  .line 386
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mImageScale:F
    sub-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    const v2, 1045220556
    div-float/2addr v0, v2
  .line 388
    const/high16 v2, 0x3f800000
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 389
    const/high16 v2, 0x43480000
    mul-float/2addr v0, v2
    float-to-long p3, v0
  :L3
  .line 391
    invoke-virtual { v1, p3, p4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 392
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
  :L4
  .line 382
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
    goto :L2
  :L5
    move-object v0, p5
    goto :L2
.end method

.method public setIsLeft(Z)V
  .registers 2
  .prologue
  .line 497
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mIsLeft:Z
  .line 498
    return-void
.end method

.method public setPreviewView(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 164
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    if-eqz v0, :L0
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mPreviewView:Landroid/view/View;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 168
    return-void
.end method

.method public showArrow(Z)V
  .registers 6
  .prologue
  .line 471
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->cancelAnimator(Landroid/animation/Animator;)V
  .line 472
    if-eqz p1, :L2
    const/high16 v0, 0x3f800000
  :L0
  .line 473
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
    cmpl-float v1, v1, v0
    if-nez v1, :L3
  :L1
  .line 494
    return-void
  :L2
  .line 472
    const/4 v0, 0
    goto :L0
  :L3
  .line 476
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
    aput v3, v1, v2
    const/4 v2, 1
    aput v0, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v2
  .line 477
    iput-object v2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAnimator:Landroid/animation/ValueAnimator;
  .line 478
    new-instance v1, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$12;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$12;-><init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
    invoke-virtual { v2, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 485
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowEndListener:Landroid/animation/AnimatorListenerAdapter;
    invoke-virtual { v2, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 486
    if-eqz p1, :L5
  .line 487
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mAppearInterpolator:Landroid/view/animation/Interpolator;
  :L4
  .line 489
    invoke-virtual { v2, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 490
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mArrowAlpha:F
    sub-float v0, v1, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 491
    const/high16 v1, 0x43480000
    mul-float/2addr v0, v1
    float-to-long v0, v0
  .line 492
    invoke-virtual { v2, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 493
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->start()V
    goto :L1
  :L5
  .line 488
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->mDisappearInterpolator:Landroid/view/animation/Interpolator;
    goto :L4
.end method
