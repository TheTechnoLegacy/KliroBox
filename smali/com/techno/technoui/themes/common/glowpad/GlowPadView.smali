.class public Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
.super Landroid/view/View;
.source "GlowPadView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;,
    Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static HIDE_ANIMATION_DELAY:I = 200

.field private final static HIDE_ANIMATION_DURATION:I = 200

.field private final static INITIAL_SHOW_HANDLE_DURATION:I = 200

.field private final static RETURN_TO_HOME_DELAY:I = 1200

.field private final static RETURN_TO_HOME_DURATION:I = 200

.field private final static REVEAL_GLOW_DELAY:I = 0

.field private final static REVEAL_GLOW_DURATION:I = 0

.field private final static RING_SCALE_COLLAPSED:F = 0.5F

.field private final static RING_SCALE_EXPANDED:F = 1.0F

.field private final static SHOW_ANIMATION_DELAY:I = 50

.field private final static SHOW_ANIMATION_DURATION:I = 200

.field private final static SNAP_MARGIN_DEFAULT:F = 20.0F

.field private final static STATE_FINISH:I = 5

.field private final static STATE_FIRST_TOUCH:I = 2

.field private final static STATE_IDLE:I = 0

.field private final static STATE_SNAP:I = 4

.field private final static STATE_START:I = 1

.field private final static STATE_TRACKING:I = 3

.field private final static TAG:Ljava/lang/String; = "GlowPadView"

.field private final static TAP_RADIUS_SCALE_ACCESSIBILITY_ENABLED:F = 1.3F

.field private final static TARGET_SCALE_COLLAPSED:F = 0.8F

.field private final static TARGET_SCALE_EXPANDED:F = 1.0F

.field private final static WAVE_ANIMATION_DURATION:I = 1350

.field private mActiveTarget:I

.field private mAllowScaling:Z

.field private mAlwaysTrackFinger:Z

.field private mAnimatingTargets:Z

.field private mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;

.field private mContext:Landroid/content/Context;

.field private mDirectionDescriptions:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private mDirectionDescriptionsResourceId:I

.field private mDragging:Z

.field private mFeedbackCount:I

.field private mFirstItemOffset:F

.field private mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;

.field private mGlowRadius:F

.field private mGrabbedState:I

.field private mGravity:I

.field private mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;

.field private mHorizontalInset:I

.field private mInitialLayout:Z

.field private mInnerRadius:F

.field private mMagneticTargets:Z

.field private mMaxTargetHeight:I

.field private mMaxTargetWidth:I

.field private mNewTargetResources:I

.field private mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;

.field private mOuterRadius:F

.field private mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;

.field private mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;

.field private mPointerId:I

.field private mResetListener:Landroid/animation/Animator$AnimatorListener;

.field private mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;

.field private mRingScaleFactor:F

.field private mSnapMargin:F

.field private mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;

.field private mTargetDescriptions:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private mTargetDescriptionsResourceId:I

.field private mTargetDrawables:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;",
      ">;"
    }
  .end annotation
.end field

.field private mTargetResourceId:I

.field private mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;

.field private mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private mVerticalInset:I

.field private mVibrationDuration:I

.field private mVibrator:Landroid/os/Vibrator;

.field private mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;

.field private mWaveCenterX:F

.field private mWaveCenterY:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 206
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 207
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 11
  .prologue
    const/4 v4, 0
    const/4 v0, 0
    const/4 v2, 0
    const/4 v1, 1
  .line 216
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 94
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
  .line 95
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-direct { v3, p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;Lcom/techno/technoui/themes/common/glowpad/GlowPadView$1;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
  .line 96
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-direct { v3, p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;Lcom/techno/technoui/themes/common/glowpad/GlowPadView$1;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
  .line 97
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-direct { v3, p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;Lcom/techno/technoui/themes/common/glowpad/GlowPadView$1;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
  .line 105
    const/4 v3, 3
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFeedbackCount:I
  .line 106
    iput v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrationDuration:I
  .line 108
    const/4 v3, -1
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
  .line 114
    const/high16 v3, 0x3f800000
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
  .line 117
    iput v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
  .line 118
    iput v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mSnapMargin:F
  .line 119
    iput v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFirstItemOffset:F
  .line 120
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMagneticTargets:Z
  .line 160
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$1;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$1;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mResetListener:Landroid/animation/Animator$AnimatorListener;
  .line 167
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$2;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
  .line 175
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$3;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$3;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 182
    new-instance v3, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$4;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$4;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
  .line 198
    const/16 v3, 48
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGravity:I
  .line 199
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInitialLayout:Z
  .line 217
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mContext:Landroid/content/Context;
  .line 218
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
  .line 221
    invoke-virtual { v3 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->density:F
  .line 222
    const/high16 v5, 0x41700000
    mul-float/2addr v5, v4
    iput v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInnerRadius:F
  .line 223
    const/high16 v5, 0x43070000
    mul-float/2addr v5, v4
    iput v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
  .line 224
    const/high16 v5, 0x42200000
    mul-float/2addr v5, v4
    iput v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mSnapMargin:F
  .line 225
    const-wide/16 v6, 0
    invoke-static { v6, v7 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v6
    double-to-float v5, v6
    iput v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFirstItemOffset:F
  .line 226
    const/16 v5, 20
    iput v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrationDuration:I
  .line 227
    iput v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFeedbackCount:I
  .line 228
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAllowScaling:Z
  .line 229
    new-instance v5, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const-string v6, "kgv_ic_lockscreen_handle"
    const-string v7, "drawable"
    invoke-static { p1, v6, v7 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    invoke-direct { v5, v3, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
    iput-object v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 230
    iget-object v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v5, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 231
    new-instance v5, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const-string v6, "kgv_ic_lockscreen_outerring"
    const-string v7, "drawable"
    invoke-static { p1, v6, v7 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    invoke-direct { v5, v3, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
    iput-object v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 232
    iput-boolean v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAlwaysTrackFinger:Z
  .line 233
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMagneticTargets:Z
  .line 234
    const-string v5, "kgv_ic_lockscreen_glowdot"
    const-string v6, "drawable"
    invoke-static { p1, v5, v6 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
  .line 235
    if-eqz v5, :L0
    invoke-virtual { v3, v5 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
  .line 236
    const/high16 v3, 0x42960000
    mul-float/2addr v3, v4
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowRadius:F
  .line 237
    const-string v3, "kgv_targets_with_camera"
    const-string v4, "array"
    invoke-static { p1, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->internalSetTargetResources(I)V
  .line 238
    const-string v3, "kgv_target_descriptions"
    const-string v4, "array"
    invoke-static { p1, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->setTargetDescriptionsResourceId(I)V
  .line 239
    const-string v3, "kgv_direction_descriptions"
    const-string v4, "array"
    invoke-static { p1, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->setDirectionDescriptionsResourceId(I)V
  .line 240
    const/16 v3, 17
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGravity:I
  .line 242
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrationDuration:I
    if-lez v3, :L2
  :L1
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->setVibrateEnabled(Z)V
  .line 244
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->assignDefaultsIfNeeded()V
  .line 246
    new-instance v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;-><init>(Landroid/graphics/drawable/Drawable;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInnerRadius:F
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->makePointCloud(FF)V
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowRadius:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setRadius(F)V
  .line 249
    return-void
  :L2
    move v1, v2
  .line 242
    goto :L1
.end method

.method private accMgr()Landroid/view/accessibility/AccessibilityManager;
  .registers 3
  .prologue
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mContext:Landroid/content/Context;
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)F
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)F
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;IFF)V
  .registers 4
  .prologue
  .line 51
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->dispatchOnFinishFinalAnimation()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)I
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mNewTargetResources:I
    return v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;I)I
  .registers 2
  .prologue
  .line 51
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mNewTargetResources:I
    return p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;I)V
  .registers 2
  .prologue
  .line 51
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->internalSetTargetResources(I)V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;ZZ)V
  .registers 3
  .prologue
  .line 51
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideTargets(ZZ)V
    return-void
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;Z)Z
  .registers 2
  .prologue
  .line 51
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAnimatingTargets:Z
    return p1
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)Lcom/techno/technoui/themes/common/glowpad/PointCloud;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    return-object v0
.end method

.method private announceTargets()V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 1199
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 1200
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
    move v0, v1
  :L0
  .line 1201
    if-ge v0, v3, :L2
  .line 1202
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v4
  .line 1203
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getDirectionDescription(I)Ljava/lang/String;
    move-result-object v5
  .line 1204
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 1205
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 1206
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    aput-object v4, v6, v1
    invoke-static { v5, v6 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
  .line 1207
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 1201
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 1210
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L3
  .line 1211
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L3
  .line 1213
    return-void
.end method

.method private assignDefaultsIfNeeded()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 964
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L0
  .line 965
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
  :L0
  .line 967
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mSnapMargin:F
    cmpl-float v0, v0, v3
    if-nez v0, :L1
  .line 968
    const/4 v0, 1
    const/high16 v1, 0x41a00000
  .line 969
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 968
    invoke-static { v0, v1, v2 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mSnapMargin:F
  :L1
  .line 971
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInnerRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L2
  .line 972
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x41200000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInnerRadius:F
  :L2
  .line 974
    return-void
.end method

.method private computeInsets(II)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 977
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getLayoutDirection()I
    move-result v0
  .line 978
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGravity:I
    invoke-static { v1, v0 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v0
  .line 980
    and-int/lit8 v1, v0, 7
    packed-switch v1, :L7
  :L0
  .line 989
    div-int/lit8 v1, p1, 2
    iput v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHorizontalInset:I
  :L1
  .line 992
    and-int/lit8 v0, v0, 112
    sparse-switch v0, :L8
  .line 1001
    div-int/lit8 v0, p2, 2
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVerticalInset:I
  :L2
  .line 1004
    return-void
  :L3
  .line 982
    iput v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHorizontalInset:I
    goto :L1
  :L4
  .line 985
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHorizontalInset:I
    goto :L1
  :L5
  .line 994
    iput v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVerticalInset:I
    goto :L2
  :L6
  .line 997
    iput p2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVerticalInset:I
    goto :L2
  .line 980
  .line 992
  :L7
  .packed-switch 3
    :L3
    :L0
    :L4
  .end packed-switch
  :L8
  .sparse-switch
    48 -> :L5
    80 -> :L6
  .end sparse-switch
.end method

.method private computeScaleFactor(IIII)F
  .registers 9
  .prologue
    const/high16 v0, 0x3f800000
  .line 1014
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAllowScaling:Z
    if-nez v1, :L1
  :L0
  .line 1050
    return v0
  :L1
  .line 1016
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getLayoutDirection()I
    move-result v1
  .line 1017
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGravity:I
    invoke-static { v2, v1 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v2
  .line 1026
    and-int/lit8 v1, v2, 7
    packed-switch v1, :L7
  :L2
  .line 1032
    if-le p1, p3, :L6
  .line 1033
    int-to-float v1, p3
    mul-float/2addr v1, v0
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
    int-to-float v3, v3
    sub-float/2addr v1, v3
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
    sub-int v3, p1, v3
    int-to-float v3, v3
    div-float/2addr v1, v3
  :L3
  .line 1038
    and-int/lit8 v2, v2, 112
    sparse-switch v2, :L8
  .line 1044
    if-le p2, p4, :L4
  .line 1045
    int-to-float v2, p4
    mul-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
    int-to-float v2, v2
    sub-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
    sub-int v2, p2, v2
    int-to-float v2, v2
    div-float/2addr v0, v2
  :L4
  .line 1050
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    goto :L0
  :L5
    move v1, v0
  .line 1029
    goto :L3
  :L6
    move v1, v0
    goto :L3
  .line 1026
  .line 1038
  :L7
  .packed-switch 3
    :L5
    :L2
    :L5
  .end packed-switch
  :L8
  .sparse-switch
    48 -> :L4
    80 -> :L4
  .end sparse-switch
.end method

.method private deactivateTargets()V
  .registers 5
  .prologue
  .line 397
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 398
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 400
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 398
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 402
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
  .line 403
    return-void
.end method

.method private dispatchOnFinishFinalAnimation()V
  .registers 2
  .prologue
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    if-eqz v0, :L0
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;->onFinishFinalAnimation()V
  :L0
  .line 420
    return-void
.end method

.method private dispatchTriggerEvent(I)V
  .registers 3
  .prologue
  .line 410
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->vibrate()V
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    if-eqz v0, :L0
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;->onTrigger(Landroid/view/View;I)V
  :L0
  .line 414
    return-void
.end method

.method private dist2(FF)F
  .registers 5
  .prologue
  .line 1185
    mul-float v0, p1, p1
    mul-float v1, p2, p2
    add-float/2addr v0, v1
    return v0
.end method

.method private doFinish()V
  .registers 7
  .prologue
    const/16 v5, 200
    const/4 v1, 1
    const/4 v4, 0
    const/4 v2, 0
  .line 423
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
  .line 424
    const/4 v0, -1
    if-eq v3, v0, :L2
    move v0, v1
  :L0
  .line 426
    if-eqz v0, :L3
  .line 429
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->highlightSelected(I)V
  .line 432
    const/16 v0, 1200
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mResetListener:Landroid/animation/Animator$AnimatorListener;
    invoke-direct { p0, v5, v0, v4, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 433
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->dispatchTriggerEvent(I)V
  .line 434
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAlwaysTrackFinger:Z
    if-nez v0, :L1
  .line 436
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->stop()V
  :L1
  .line 444
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->setGrabbedState(I)V
  .line 445
    return-void
  :L2
    move v0, v2
  .line 424
    goto :L0
  :L3
  .line 440
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
    invoke-direct { p0, v5, v2, v4, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 441
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideTargets(ZZ)V
    goto :L1
.end method

.method private dump()V
  .registers 4
  .prologue
  .line 256
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Outer Radius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 257
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "SnapMargin = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mSnapMargin:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 258
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "FeedbackCount = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFeedbackCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 259
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "VibrationDuration = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrationDuration:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 260
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "GlowRadius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 261
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterX = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 262
    const-string v0, "GlowPadView"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterY = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 263
    return-void
.end method

.method private getAngle(FI)F
  .registers 5
  .prologue
  .line 1151
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFirstItemOffset:F
    int-to-float v1, p2
    mul-float/2addr v1, p1
    add-float/2addr v0, v1
    return v0
.end method

.method private getDirectionDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 1228
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 1229
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
  .line 1230
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 1231
    const-string v0, "GlowPadView"
    const-string v1, "The number of target drawables must be equal to the number of direction descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1233
    const/4 v0, 0
  :L1
  .line 1236
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private getRingHeight()F
  .registers 5
  .prologue
  .line 1075
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    return v0
.end method

.method private getRingWidth()F
  .registers 5
  .prologue
  .line 1071
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    return v0
.end method

.method private getScaledGlowRadiusSquared()F
  .registers 3
  .prologue
  .line 1190
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->accMgr()Landroid/view/accessibility/AccessibilityManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 1191
    const v0, 1067869798
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowRadius:F
    mul-float/2addr v0, v1
  :L0
  .line 1195
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->square(F)F
    move-result v0
    return v0
  :L1
  .line 1193
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowRadius:F
    goto :L0
.end method

.method private getSliceAngle()F
  .registers 5
  .prologue
  .line 1155
    const-wide v0, -4604611780675359464L
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    int-to-double v2, v2
    div-double/2addr v0, v2
    double-to-float v0, v0
    return v0
.end method

.method private getTargetDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 1216
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 1217
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
  .line 1218
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 1219
    const-string v0, "GlowPadView"
    const-string v1, "The number of target drawables must be equal to the number of target descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1221
    const/4 v0, 0
  :L1
  .line 1224
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private handleCancel(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
    const/4 v1, -1
  .line 799
    iput v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
  .line 801
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 802
    if-ne v0, v1, :L0
    const/4 v0, 0
  :L0
  .line 803
    const/4 v1, 5
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
  .line 804
    return-void
.end method

.method private handleDown(Landroid/view/MotionEvent;)V
  .registers 6
  .prologue
  .line 775
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 776
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
  .line 777
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v2
  .line 778
    const/4 v3, 1
    invoke-direct { p0, v3, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
  .line 779
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->trySwitchToFirstTouchState(FF)Z
    move-result v3
    if-nez v3, :L1
  .line 780
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDragging:Z
  :L0
  .line 785
    return-void
  :L1
  .line 782
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointerId:I
  .line 783
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateGlowPosition(FF)V
    goto :L0
.end method

.method private handleMove(Landroid/view/MotionEvent;)V
  .registers 30
  .prologue
  .line 807
    const/4 v4, -1
  .line 808
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v10
  .line 809
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
  .line 810
    invoke-virtual { v11 }, Ljava/util/ArrayList;->size()I
    move-result v12
  .line 811
    const/4 v8, 0
  .line 812
    const/4 v3, 0
  .line 813
    const/4 v6, 0
  .line 814
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointerId:I
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v13
  .line 816
    const/4 v2, -1
    if-ne v13, v2, :L1
  :L0
  .line 905
    return-void
  :L1
  .line 820
    const/4 v2, 0
    move v7, v2
    move v5, v3
    move v9, v8
  :L2
    add-int/lit8 v2, v10, 1
    if-ge v7, v2, :L19
  .line 821
    if-ge v7, v10, :L13
    move-object/from16 v0, p1
    invoke-virtual { v0, v13, v7 }, Landroid/view/MotionEvent;->getHistoricalX(II)F
    move-result v2
    move v5, v2
  :L3
  .line 823
    if-ge v7, v10, :L14
    move-object/from16 v0, p1
    invoke-virtual { v0, v13, v7 }, Landroid/view/MotionEvent;->getHistoricalY(II)F
    move-result v2
  :L4
  .line 826
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    sub-float v14, v5, v3
  .line 827
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    sub-float v15, v2, v3
  .line 828
    move-object/from16 v0, p0
    invoke-direct { v0, v14, v15 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->dist2(FF)F
    move-result v3
    float-to-double v8, v3
    invoke-static { v8, v9 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v8
    double-to-float v3, v8
  .line 829
    move-object/from16 v0, p0
    iget v8, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    cmpl-float v8, v3, v8
    if-lez v8, :L15
    move-object/from16 v0, p0
    iget v8, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    div-float v3, v8, v3
  :L5
  .line 830
    mul-float v9, v14, v3
  .line 831
    mul-float v8, v15, v3
  .line 832
    neg-float v3, v15
    float-to-double v0, v3
    move-wide/from16 v16, v0
    float-to-double v0, v14
    move-wide/from16 v18, v0
    invoke-static/range { v16 .. v19 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v16
  .line 834
    move-object/from16 v0, p0
    iget-boolean v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDragging:Z
    if-nez v3, :L6
  .line 835
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->trySwitchToFirstTouchState(FF)Z
  :L6
  .line 838
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDragging:Z
    if-eqz v2, :L17
  .line 840
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mSnapMargin:F
    sub-float/2addr v2, v3
  .line 841
    mul-float v18, v2, v2
  .line 843
    const/4 v5, 0
    move v3, v6
  :L7
    if-ge v5, v12, :L18
  .line 844
    invoke-virtual { v11, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 846
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFirstItemOffset:F
    float-to-double v0, v6
    move-wide/from16 v20, v0
    int-to-double v0, v5
    move-wide/from16 v22, v0
    const-wide v24, 4602678819172646912L
    sub-double v22, v22, v24
    const-wide v24, 4611686018427387904L
    mul-double v22, v22, v24
    const-wide v24, 4614256656552045848L
    mul-double v22, v22, v24
    int-to-double v0, v12
    move-wide/from16 v24, v0
    div-double v22, v22, v24
    add-double v20, v20, v22
  .line 847
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFirstItemOffset:F
    float-to-double v0, v6
    move-wide/from16 v22, v0
    int-to-double v0, v5
    move-wide/from16 v24, v0
    const-wide v26, 4602678819172646912L
    add-double v24, v24, v26
    const-wide v26, 4611686018427387904L
    mul-double v24, v24, v26
    const-wide v26, 4614256656552045848L
    mul-double v24, v24, v26
    int-to-double v0, v12
    move-wide/from16 v26, v0
    div-double v24, v24, v26
    add-double v22, v22, v24
  .line 848
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->isEnabled()Z
    move-result v2
    if-eqz v2, :L27
  .line 849
    cmpl-double v2, v16, v20
    if-lez v2, :L8
    cmpg-double v2, v16, v22
    if-lez v2, :L10
  :L8
    const-wide v24, 4618760256179416344L
    add-double v24, v24, v16
    cmpl-double v2, v24, v20
    if-lez v2, :L9
    const-wide v24, 4618760256179416344L
    add-double v24, v24, v16
    cmpg-double v2, v24, v22
    if-lez v2, :L10
  :L9
    const-wide v24, 4618760256179416344L
    sub-double v24, v16, v24
    cmpl-double v2, v24, v20
    if-lez v2, :L16
    const-wide v20, 4618760256179416344L
    sub-double v20, v16, v20
    cmpg-double v2, v20, v22
    if-gtz v2, :L16
  :L10
    const/4 v2, 1
  :L11
  .line 855
    if-eqz v2, :L27
    move-object/from16 v0, p0
    invoke-direct { v0, v14, v15 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->dist2(FF)F
    move-result v2
    cmpl-float v2, v2, v18
    if-lez v2, :L27
  .line 857
    move-wide/from16 v0, v16
    neg-double v2, v0
    double-to-float v2, v2
    move v4, v5
  :L12
  .line 843
    add-int/lit8 v5, v5, 1
    move v3, v2
    goto/16 :L7
  :L13
  .line 822
    move-object/from16 v0, p1
    invoke-virtual { v0, v13 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    move v5, v2
    goto/16 :L3
  :L14
  .line 824
    move-object/from16 v0, p1
    invoke-virtual { v0, v13 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v2
    goto/16 :L4
  :L15
  .line 829
    const/high16 v3, 0x3f800000
    goto/16 :L5
  :L16
  .line 849
    const/4 v2, 0
    goto :L11
  :L17
    move v3, v6
  :L18
  .line 820
    add-int/lit8 v2, v7, 1
    move v7, v2
    move v6, v3
    move v5, v8
    goto/16 :L2
  :L19
  .line 866
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDragging:Z
    if-eqz v2, :L0
  .line 870
    const/4 v2, -1
    if-eq v4, v2, :L26
  .line 871
    const/4 v2, 4
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v9, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
  .line 872
    move-object/from16 v0, p0
    invoke-direct { v0, v9, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateGlowPosition(FF)V
  :L20
  .line 878
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
    if-eq v2, v4, :L25
  .line 880
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
    const/4 v3, -1
    if-eq v2, v3, :L22
  .line 881
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 882
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->hasState([I)Z
    move-result v3
    if-eqz v3, :L21
  .line 883
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  :L21
  .line 885
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMagneticTargets:Z
    if-eqz v2, :L22
  .line 886
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    move-object/from16 v0, p0
    iget v5, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v3, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPosition(IFF)V
  :L22
  .line 890
    const/4 v2, -1
    if-eq v4, v2, :L25
  .line 891
    invoke-virtual { v11, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 892
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->hasState([I)Z
    move-result v3
    if-eqz v3, :L23
  .line 893
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  :L23
  .line 895
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMagneticTargets:Z
    if-eqz v2, :L24
  .line 896
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    move-object/from16 v0, p0
    invoke-direct { v0, v4, v2, v3, v6 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPosition(IFFF)V
  :L24
  .line 898
    invoke-direct/range { p0 .. p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->accMgr()Landroid/view/accessibility/AccessibilityManager;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v2
    if-eqz v2, :L25
  .line 899
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v2
  .line 900
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L25
  .line 904
    move-object/from16 v0, p0
    iput v4, v0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
    goto/16 :L0
  :L26
  .line 874
    const/4 v2, 3
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v9, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
  .line 875
    move-object/from16 v0, p0
    invoke-direct { v0, v9, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateGlowPosition(FF)V
    goto/16 :L20
  :L27
    move v2, v3
    goto/16 :L12
.end method

.method private handleUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 789
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 790
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointerId:I
    if-ne v1, v2, :L0
  .line 791
    const/4 v1, 5
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
  :L0
  .line 793
    return-void
.end method

.method private hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .registers 13
  .prologue
    const/4 v7, 0
  .line 384
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->cancel()V
  .line 385
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    int-to-long v2, p1
    const/16 v4, 14
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v5, 0
    const-string v6, "ease"
    aput-object v6, v4, v5
    const/4 v5, 1
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/Ease$Quart;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v6, v4, v5
    const/4 v5, 2
    const-string v6, "delay"
    aput-object v6, v4, v5
    const/4 v5, 3
  .line 387
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "alpha"
    aput-object v6, v4, v5
    const/4 v5, 5
  .line 388
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "x"
    aput-object v6, v4, v5
    const/4 v5, 7
  .line 389
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "y"
    aput-object v6, v4, v5
    const/16 v5, 9
  .line 390
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/16 v5, 10
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/16 v5, 11
    iget-object v6, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 12
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 13
    aput-object p4, v4, v5
  .line 385
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 394
    return-void
.end method

.method private hideTargets(ZZ)V
  .registers 16
  .prologue
  .line 462
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->cancel()V
  .line 465
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAnimatingTargets:Z
  .line 466
    if-eqz p1, :L4
    const/16 v0, 200
    move v4, v0
  :L0
  .line 467
    if-eqz p1, :L5
    const/16 v0, 200
    move v3, v0
  :L1
  .line 469
    if-eqz p2, :L6
  .line 470
    const/high16 v0, 0x3f800000
    move v1, v0
  :L2
  .line 471
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 472
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeOut:Landroid/animation/TimeInterpolator;
  .line 473
    const/4 v0, 0
    move v2, v0
  :L3
    if-ge v2, v5, :L7
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 475
    sget-object v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 476
    iget-object v7, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    int-to-long v8, v4
    const/16 v10, 12
    new-array v10, v10, [Ljava/lang/Object;
    const/4 v11, 0
    const-string v12, "ease"
    aput-object v12, v10, v11
    const/4 v11, 1
    aput-object v6, v10, v11
    const/4 v11, 2
    const-string v12, "alpha"
    aput-object v12, v10, v11
    const/4 v11, 3
    const/4 v12, 0
  .line 478
    invoke-static { v12 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/4 v11, 4
    const-string v12, "scaleX"
    aput-object v12, v10, v11
    const/4 v11, 5
  .line 479
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/4 v11, 6
    const-string v12, "scaleY"
    aput-object v12, v10, v11
    const/4 v11, 7
  .line 480
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/16 v11, 8
    const-string v12, "delay"
    aput-object v12, v10, v11
    const/16 v11, 9
  .line 481
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    aput-object v12, v10, v11
    const/16 v11, 10
    const-string v12, "onUpdate"
    aput-object v12, v10, v11
    const/16 v11, 11
    iget-object v12, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v12, v10, v11
  .line 476
    invoke-static { v0, v8, v9, v10 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v7, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 473
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L3
  :L4
  .line 466
    const/4 v0, 0
    move v4, v0
    goto :L0
  :L5
  .line 467
    const/4 v0, 0
    move v3, v0
    goto :L1
  :L6
  .line 470
    const v0, 1061997773
    move v1, v0
    goto :L2
  :L7
  .line 485
    if-eqz p2, :L9
  .line 486
    const/high16 v0, 0x3f800000
  :L8
  .line 487
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    mul-float/2addr v0, v1
  .line 488
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    int-to-long v4, v4
    const/16 v7, 14
    new-array v7, v7, [Ljava/lang/Object;
    const/4 v8, 0
    const-string v9, "ease"
    aput-object v9, v7, v8
    const/4 v8, 1
    aput-object v6, v7, v8
    const/4 v6, 2
    const-string v8, "alpha"
    aput-object v8, v7, v6
    const/4 v6, 3
    const/4 v8, 0
  .line 490
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v7, v6
    const/4 v6, 4
    const-string v8, "scaleX"
    aput-object v8, v7, v6
    const/4 v6, 5
  .line 491
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v7, v6
    const/4 v6, 6
    const-string v8, "scaleY"
    aput-object v8, v7, v6
    const/4 v6, 7
  .line 492
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    aput-object v0, v7, v6
    const/16 v0, 8
    const-string v6, "delay"
    aput-object v6, v7, v0
    const/16 v0, 9
  .line 493
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v7, v0
    const/16 v0, 10
    const-string v3, "onUpdate"
    aput-object v3, v7, v0
    const/16 v0, 11
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v3, v7, v0
    const/16 v0, 12
    const-string v3, "onComplete"
    aput-object v3, v7, v0
    const/16 v0, 13
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v3, v7, v0
  .line 488
    invoke-static { v2, v4, v5, v7 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 498
    return-void
  :L9
  .line 486
    const/high16 v0, 0x3f000000
    goto :L8
.end method

.method private hideUnselected(I)V
  .registers 5
  .prologue
  .line 454
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 455
    if-eq v1, p1, :L1
  .line 456
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  :L1
  .line 454
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 459
    return-void
.end method

.method private highlightSelected(I)V
  .registers 4
  .prologue
  .line 449
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v1, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_ACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 450
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideUnselected(I)V
  .line 451
    return-void
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 252
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p1, p2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private internalSetTargetResources(I)V
  .registers 9
  .prologue
  .line 554
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->loadDrawableArray(I)Ljava/util/ArrayList;
    move-result-object v4
  .line 555
    iput-object v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
  .line 556
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetResourceId:I
  .line 558
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v3
  .line 559
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v2
  .line 560
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 561
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v5, :L1
  .line 562
    invoke-virtual { v4, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 563
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v6
    invoke-static { v3, v6 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 564
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 561
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 566
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
    if-ne v0, v3, :L2
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
    if-eq v0, v2, :L4
  :L2
  .line 567
    iput v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
  .line 568
    iput v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
  .line 569
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->requestLayout()V
  :L3
  .line 574
    return-void
  :L4
  .line 571
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPositions(FF)V
  .line 572
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updatePointCloudPosition(FF)V
    goto :L3
.end method

.method private loadDescriptions(I)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/ArrayList",
      "<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 7
  .prologue
  .line 1240
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v1
  .line 1241
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->length()I
    move-result v2
  .line 1242
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 1243
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L1
  .line 1244
    invoke-virtual { v1, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v4
  .line 1245
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 1243
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 1247
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 1248
    return-object v3
.end method

.method private loadDrawableArray(I)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;",
      ">;"
    }
  .end annotation
  .registers 10
  .prologue
    const/4 v1, 0
  .line 540
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
  .line 541
    invoke-virtual { v3, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v4
  .line 542
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->length()I
    move-result v5
  .line 543
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6, v5 }, Ljava/util/ArrayList;-><init>(I)V
    move v2, v1
  :L0
  .line 544
    if-ge v2, v5, :L3
  .line 545
    invoke-virtual { v4, v2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v0
  .line 546
    new-instance v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    if-eqz v0, :L2
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I
  :L1
    invoke-direct { v7, v3, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
  .line 547
    invoke-virtual { v6, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 544
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L2
    move v0, v1
  .line 546
    goto :L1
  :L3
  .line 549
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->recycle()V
  .line 550
    return-object v6
.end method

.method private replaceTargetDrawables(Landroid/content/res/Resources;II)Z
  .registers 10
  .prologue
    const/4 v0, 0
  .line 1283
    if-eqz p2, :L0
    if-nez p3, :L2
  :L0
    move v1, v0
  :L1
  .line 1302
    return v1
  :L2
  .line 1288
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
  .line 1289
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v4
    move v2, v0
    move v1, v0
  :L3
  .line 1290
    if-ge v2, v4, :L5
  .line 1291
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1292
    if-eqz v0, :L6
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v5
    if-ne v5, p2, :L6
  .line 1293
    invoke-virtual { v0, p1, p3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setDrawable(Landroid/content/res/Resources;I)V
  .line 1294
    const/4 v0, 1
  :L4
  .line 1290
    add-int/lit8 v2, v2, 1
    move v1, v0
    goto :L3
  :L5
  .line 1298
    if-eqz v1, :L1
  .line 1299
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->requestLayout()V
    goto :L1
  :L6
    move v0, v1
    goto :L4
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 312
  .line 313
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 314
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 325
    return p2
  :L1
  .line 319
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    goto :L0
  .line 314
  :L2
  .sparse-switch
    -2147483648 -> :L1
    0 -> :L0
  .end sparse-switch
.end method

.method private setGrabbedState(I)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 934
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGrabbedState:I
    if-eq p1, v0, :L2
  .line 935
    if-eqz p1, :L0
  .line 936
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->vibrate()V
  :L0
  .line 938
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGrabbedState:I
  .line 939
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    if-eqz v0, :L2
  .line 940
    if-nez p1, :L3
  .line 941
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;->onReleased(Landroid/view/View;I)V
  :L1
  .line 945
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L2
  .line 948
    return-void
  :L3
  .line 943
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;->onGrabbed(Landroid/view/View;I)V
    goto :L1
.end method

.method private showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .registers 12
  .prologue
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->cancel()V
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    int-to-long v2, p1
    const/16 v4, 10
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v5, 0
    const-string v6, "ease"
    aput-object v6, v4, v5
    const/4 v5, 1
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeIn:Landroid/animation/TimeInterpolator;
    aput-object v6, v4, v5
    const/4 v5, 2
    const-string v6, "delay"
    aput-object v6, v4, v5
    const/4 v5, 3
  .line 375
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "alpha"
    aput-object v6, v4, v5
    const/4 v5, 5
  .line 376
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 9
    aput-object p4, v4, v5
  .line 373
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 379
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 380
    return-void
.end method

.method private showTargets(Z)V
  .registers 13
  .prologue
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->stop()V
  .line 502
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAnimatingTargets:Z
  .line 503
    if-eqz p1, :L3
    const/16 v0, 50
    move v3, v0
  :L0
  .line 504
    if-eqz p1, :L4
    const/16 v0, 200
    move v1, v0
  :L1
  .line 505
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 506
    const/4 v0, 0
    move v2, v0
  :L2
    if-ge v2, v4, :L5
  .line 507
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 508
    sget-object v5, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 509
    iget-object v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    int-to-long v6, v1
    const/16 v8, 12
    new-array v8, v8, [Ljava/lang/Object;
    const/4 v9, 0
    const-string v10, "ease"
    aput-object v10, v8, v9
    const/4 v9, 1
    sget-object v10, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v10, v8, v9
    const/4 v9, 2
    const-string v10, "alpha"
    aput-object v10, v8, v9
    const/4 v9, 3
    const/high16 v10, 0x3f800000
  .line 511
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/4 v9, 4
    const-string v10, "scaleX"
    aput-object v10, v8, v9
    const/4 v9, 5
    const/high16 v10, 0x3f800000
  .line 512
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/4 v9, 6
    const-string v10, "scaleY"
    aput-object v10, v8, v9
    const/4 v9, 7
    const/high16 v10, 0x3f800000
  .line 513
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/16 v9, 8
    const-string v10, "delay"
    aput-object v10, v8, v9
    const/16 v9, 9
  .line 514
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v10
    aput-object v10, v8, v9
    const/16 v9, 10
    const-string v10, "onUpdate"
    aput-object v10, v8, v9
    const/16 v9, 11
    iget-object v10, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v10, v8, v9
  .line 509
    invoke-static { v0, v6, v7, v8 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v5, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 506
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L2
  :L3
  .line 503
    const/4 v0, 0
    move v3, v0
    goto :L0
  :L4
  .line 504
    const/4 v0, 0
    move v1, v0
    goto :L1
  :L5
  .line 518
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    const/high16 v2, 0x3f800000
    mul-float/2addr v0, v2
  .line 519
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    int-to-long v6, v1
    const/16 v1, 14
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v5, 0
    const-string v8, "ease"
    aput-object v8, v1, v5
    const/4 v5, 1
    sget-object v8, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v8, v1, v5
    const/4 v5, 2
    const-string v8, "alpha"
    aput-object v8, v1, v5
    const/4 v5, 3
    const/high16 v8, 0x3f800000
  .line 521
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v1, v5
    const/4 v5, 4
    const-string v8, "scaleX"
    aput-object v8, v1, v5
    const/4 v5, 5
  .line 522
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v1, v5
    const/4 v5, 6
    const-string v8, "scaleY"
    aput-object v8, v1, v5
    const/4 v5, 7
  .line 523
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    aput-object v0, v1, v5
    const/16 v0, 8
    const-string v5, "delay"
    aput-object v5, v1, v0
    const/16 v0, 9
  .line 524
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v1, v0
    const/16 v0, 10
    const-string v3, "onUpdate"
    aput-object v3, v1, v0
    const/16 v0, 11
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v3, v1, v0
    const/16 v0, 12
    const-string v3, "onComplete"
    aput-object v3, v1, v0
    const/16 v0, 13
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v3, v1, v0
  .line 519
    invoke-static { v4, v6, v7, v1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 528
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 529
    return-void
.end method

.method private square(F)F
  .registers 3
  .prologue
  .line 1181
    mul-float v0, p1, p1
    return v0
.end method

.method private startBackgroundAnimation(IF)V
  .registers 9
  .prologue
  .line 713
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 714
    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAlwaysTrackFinger:Z
    if-eqz v1, :L1
    if-eqz v0, :L1
  .line 715
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    if-eqz v1, :L0
  .line 716
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 718
    int-to-long v2, p1
    const/4 v1, 6
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v4, 0
    const-string v5, "ease"
    aput-object v5, v1, v4
    const/4 v4, 1
    sget-object v5, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeIn:Landroid/animation/TimeInterpolator;
    aput-object v5, v1, v4
    const/4 v4, 2
    const-string v5, "alpha"
    aput-object v5, v1, v4
    const/4 v4, 3
    const/high16 v5, 0x437f0000
    mul-float/2addr v5, p2
    float-to-int v5, v5
  .line 720
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v1, v4
    const/4 v4, 4
    const-string v5, "delay"
    aput-object v5, v1, v4
    const/4 v4, 5
    const/16 v5, 50
  .line 721
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v1, v4
  .line 718
    invoke-static { v0, v2, v3, v1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 722
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  :L1
  .line 724
    return-void
.end method

.method private startWaveAnimation()V
  .registers 10
  .prologue
    const/4 v8, 0
    const/high16 v7, 0x40000000
  .line 678
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->cancel()V
  .line 679
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 680
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v7
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setRadius(F)V
  .line 681
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const-wide/16 v2, 1350
    const/16 v4, 10
    new-array v4, v4, [Ljava/lang/Object;
    const-string v5, "ease"
    aput-object v5, v4, v8
    const/4 v5, 1
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v6, v4, v5
    const/4 v5, 2
    const-string v6, "delay"
    aput-object v6, v4, v5
    const/4 v5, 3
  .line 683
    invoke-static { v8 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "radius"
    aput-object v6, v4, v5
    const/4 v5, 5
    iget v6, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v6, v7
  .line 684
    invoke-static { v6 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 9
    new-instance v6, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$5;
    invoke-direct { v6, p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$5;-><init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
    aput-object v6, v4, v5
  .line 681
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 693
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 694
    return-void
.end method

.method private stopAndHideWaveAnimation()V
  .registers 3
  .prologue
  .line 673
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->cancel()V
  .line 674
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 675
    return-void
.end method

.method private switchToState(IFF)V
  .registers 10
  .prologue
    const/4 v5, 1
    const/4 v4, 0
    const/high16 v3, 0x3f800000
    const/4 v2, 0
    const/4 v1, 0
  .line 329
    packed-switch p1, :L7
  :L0
  .line 368
    return-void
  :L1
  .line 331
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->deactivateTargets()V
  .line 332
    invoke-direct { p0, v1, v1, v2, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 333
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->startBackgroundAnimation(IF)V
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v1, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
    goto :L0
  :L2
  .line 339
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->startBackgroundAnimation(IF)V
    goto :L0
  :L3
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 344
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->deactivateTargets()V
  .line 345
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->showTargets(Z)V
  .line 346
    const/16 v0, 200
    invoke-direct { p0, v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->startBackgroundAnimation(IF)V
  .line 347
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->setGrabbedState(I)V
  .line 348
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->accMgr()Landroid/view/accessibility/AccessibilityManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 349
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->announceTargets()V
    goto :L0
  :L4
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 355
    invoke-direct { p0, v1, v1, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
    goto :L0
  :L5
  .line 360
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 361
    invoke-direct { p0, v1, v1, v2, v4 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
    goto :L0
  :L6
  .line 365
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->doFinish()V
    goto :L0
  .line 329
  :L7
  .packed-switch 0
    :L1
    :L2
    :L3
    :L4
    :L5
    :L6
  .end packed-switch
.end method

.method private trySwitchToFirstTouchState(FF)Z
  .registers 8
  .prologue
    const/4 v0, 1
  .line 951
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
    sub-float v1, p1, v1
  .line 952
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
    sub-float v2, p2, v2
  .line 953
    iget-boolean v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAlwaysTrackFinger:Z
    if-nez v3, :L0
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->dist2(FF)F
    move-result v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getScaledGlowRadiusSquared()F
    move-result v4
    cmpg-float v3, v3, v4
    if-gtz v3, :L2
  :L0
  .line 955
    const/4 v3, 2
    invoke-direct { p0, v3, p1, p2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->switchToState(IFF)V
  .line 956
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateGlowPosition(FF)V
  .line 957
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDragging:Z
  :L1
  .line 960
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private updateGlowPosition(FF)V
  .registers 7
  .prologue
    const/high16 v3, 0x3f800000
  .line 766
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getX()F
    move-result v0
    sub-float v0, p1, v0
  .line 767
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getY()F
    move-result v1
    sub-float v1, p2, v1
  .line 768
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    div-float v2, v3, v2
    mul-float/2addr v0, v2
  .line 769
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    div-float v2, v3, v2
    mul-float/2addr v1, v2
  .line 770
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v2, v2, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getX()F
    move-result v3
    add-float/2addr v0, v3
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setX(F)V
  .line 771
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getY()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setY(F)V
  .line 772
    return-void
.end method

.method private updatePointCloudPosition(FF)V
  .registers 4
  .prologue
  .line 1159
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->setCenter(FF)V
  .line 1160
    return-void
.end method

.method private updateTargetPosition(IFF)V
  .registers 5
  .prologue
  .line 1118
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getSliceAngle()F
    move-result v0
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getAngle(FI)F
    move-result v0
  .line 1119
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPosition(IFFF)V
  .line 1120
    return-void
.end method

.method private updateTargetPosition(IFFF)V
  .registers 11
  .prologue
    const/high16 v2, 0x40000000
  .line 1123
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getRingWidth()F
    move-result v0
    div-float v1, v0, v2
  .line 1124
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getRingHeight()F
    move-result v0
    div-float v2, v0, v2
  .line 1125
    if-ltz p1, :L0
  .line 1126
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
  .line 1127
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1128
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1129
    invoke-virtual { v0, p3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1130
    float-to-double v4, p4
    invoke-static { v4, v5 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v4
    double-to-float v3, v4
    mul-float/2addr v1, v3
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setX(F)V
  .line 1131
    float-to-double v4, p4
    invoke-static { v4, v5 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v4
    double-to-float v1, v4
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setY(F)V
  :L0
  .line 1133
    return-void
.end method

.method private updateTargetPositions(FF)V
  .registers 4
  .prologue
  .line 1136
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPositions(FFZ)V
  .line 1137
    return-void
.end method

.method private updateTargetPositions(FFZ)V
  .registers 8
  .prologue
  .line 1140
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v1
  .line 1141
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getSliceAngle()F
    move-result v2
  .line 1143
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L3
  .line 1144
    if-eqz p3, :L1
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mActiveTarget:I
    if-eq v0, v3, :L2
  :L1
  .line 1145
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getAngle(FI)F
    move-result v3
    invoke-direct { p0, v0, p1, p2, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPosition(IFFF)V
  :L2
  .line 1143
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 1148
    return-void
.end method

.method private vibrate()V
  .registers 5
  .prologue
    const/4 v0, 1
  .line 532
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mContext:Landroid/content/Context;
  .line 533
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "haptic_feedback_enabled"
  .line 532
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-eqz v1, :L2
  :L0
  .line 534
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrator:Landroid/os/Vibrator;
    if-eqz v1, :L1
    if-eqz v0, :L1
  .line 535
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrator:Landroid/os/Vibrator;
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrationDuration:I
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/os/Vibrator;->vibrate(J)V
  :L1
  .line 537
    return-void
  :L2
  .line 532
    const/4 v0, 0
    goto :L0
.end method

.method public getDirectionDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 633
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptionsResourceId:I
    return v0
.end method

.method public getResourceIdForTarget(I)I
  .registers 3
  .prologue
  .line 1252
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1253
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    return v0
  :L1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v0
    goto :L0
.end method

.method protected getScaledSuggestedMinimumHeight()I
  .registers 5
  .prologue
  .line 306
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getScaledSuggestedMinimumWidth()I
  .registers 5
  .prologue
  .line 298
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 4
  .prologue
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 4
  .prologue
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRadius:F
    mul-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method public getTargetDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 612
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptionsResourceId:I
    return v0
.end method

.method public getTargetPosition(I)I
  .registers 4
  .prologue
  .line 1272
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L3
  .line 1273
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1274
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v0
    if-ne v0, p1, :L2
  :L1
  .line 1278
    return v1
  :L2
  .line 1272
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 1278
    const/4 v1, -1
    goto :L1
.end method

.method public getTargetResourceId()I
  .registers 2
  .prologue
  .line 591
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetResourceId:I
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 5
  .prologue
  .line 1164
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->draw(Landroid/graphics/Canvas;)V
  .line 1165
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 1166
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 1167
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L2
  .line 1168
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1169
    if-eqz v0, :L1
  .line 1170
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  :L1
  .line 1167
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 1173
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 1174
    return-void
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v2, 1
  .line 909
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->accMgr()Landroid/view/accessibility/AccessibilityManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 910
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 911
    packed-switch v0, :L5
  :L0
  .line 922
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 923
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 925
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
  .line 926
    return v2
  :L2
  .line 913
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 916
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 919
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 911
  :L5
  .packed-switch 7
    :L3
    :L0
    :L2
    :L4
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 14
  .prologue
    const/high16 v7, 0x40000000
    const/4 v6, 0
  .line 1080
    invoke-super/range { p0 .. p5 }, Landroid/view/View;->onLayout(ZIIII)V
  .line 1081
    sub-int v0, p4, p2
  .line 1082
    sub-int v1, p5, p3
  .line 1086
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getRingWidth()F
    move-result v2
  .line 1087
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getRingHeight()F
    move-result v3
  .line 1088
    iget v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHorizontalInset:I
    int-to-float v4, v4
    int-to-float v0, v0
    iget v5, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetWidth:I
    int-to-float v5, v5
    add-float/2addr v2, v5
  .line 1089
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    div-float/2addr v0, v7
    add-float/2addr v0, v4
  .line 1090
    iget v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVerticalInset:I
    int-to-float v2, v2
    int-to-float v1, v1
    iget v4, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mMaxTargetHeight:I
    int-to-float v4, v4
    add-float/2addr v3, v4
  .line 1091
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    div-float/2addr v1, v7
    add-float/2addr v1, v2
  .line 1093
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInitialLayout:Z
    if-eqz v2, :L0
  .line 1094
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->stopAndHideWaveAnimation()V
  .line 1095
    invoke-direct { p0, v6, v6 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideTargets(ZZ)V
  .line 1096
    iput-boolean v6, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mInitialLayout:Z
  :L0
  .line 1099
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1100
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1102
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->setScale(F)V
  .line 1104
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1105
    iget-object v2, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1107
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateTargetPositions(FF)V
  .line 1108
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updatePointCloudPosition(FF)V
  .line 1109
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->updateGlowPosition(FF)V
  .line 1111
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterX:F
  .line 1112
    iput v1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveCenterY:F
  .line 1115
    return-void
.end method

.method protected onMeasure(II)V
  .registers 7
  .prologue
  .line 1055
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getSuggestedMinimumWidth()I
    move-result v0
  .line 1056
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getSuggestedMinimumHeight()I
    move-result v1
  .line 1057
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->resolveMeasured(II)I
    move-result v2
  .line 1058
    invoke-direct { p0, p2, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->resolveMeasured(II)I
    move-result v3
  .line 1060
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->computeScaleFactor(IIII)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mRingScaleFactor:F
  .line 1063
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getScaledSuggestedMinimumWidth()I
    move-result v0
  .line 1064
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getScaledSuggestedMinimumHeight()I
    move-result v1
  .line 1066
    sub-int v0, v2, v0
    sub-int v1, v3, v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->computeInsets(II)V
  .line 1067
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->setMeasuredDimension(II)V
  .line 1068
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 1
  .line 728
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 729
    const/4 v0, 0
  .line 730
    packed-switch v2, :L7
  :L0
  .line 761
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->invalidate()V
  .line 762
    if-eqz v0, :L6
  :L1
    return v1
  :L2
  .line 734
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleDown(Landroid/view/MotionEvent;)V
  .line 735
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 737
    goto :L0
  :L3
  .line 741
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 743
    goto :L0
  :L4
  .line 748
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleMove(Landroid/view/MotionEvent;)V
  .line 749
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleUp(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 751
    goto :L0
  :L5
  .line 755
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleMove(Landroid/view/MotionEvent;)V
  .line 756
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->handleCancel(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 757
    goto :L0
  :L6
  .line 762
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    goto :L1
  .line 730
  :L7
  .packed-switch 0
    :L2
    :L4
    :L3
    :L5
    :L0
    :L2
    :L4
  .end packed-switch
.end method

.method public ping()V
  .registers 9
  .prologue
    const/4 v1, 0
  .line 654
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mFeedbackCount:I
    if-lez v0, :L1
  .line 655
    const/4 v2, 1
  .line 656
    iget-object v3, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
  .line 659
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->size()I
    move-result v0
    if-lez v0, :L2
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L2
  .line 660
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v4
  .line 661
    const-wide/16 v6, 675
    cmp-long v0, v4, v6
    if-gez v0, :L2
    move v0, v1
  :L0
  .line 666
    if-eqz v0, :L1
  .line 667
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->startWaveAnimation()V
  :L1
  .line 670
    return-void
  :L2
    move v0, v2
    goto :L0
.end method

.method public reset(Z)V
  .registers 5
  .prologue
    const/4 v2, 0
    const/4 v1, 0
  .line 703
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->stop()V
  .line 704
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->stop()V
  .line 705
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->startBackgroundAnimation(IF)V
  .line 706
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->stopAndHideWaveAnimation()V
  .line 707
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideTargets(ZZ)V
  .line 708
    const/4 v0, 0
    invoke-direct { p0, v1, v1, v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 709
    invoke-static { }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->reset()V
  .line 710
    return-void
.end method

.method public resumeAnimations()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 272
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->setSuspended(Z)V
  .line 273
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->setSuspended(Z)V
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->setSuspended(Z)V
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 276
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->start()V
  .line 278
    return-void
.end method

.method public setDirectionDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 621
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptionsResourceId:I
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 623
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 625
    return-void
.end method

.method public setEnableTarget(IZ)V
  .registers 6
  .prologue
  .line 1257
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 1258
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1259
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v2
    if-ne v2, p1, :L2
  .line 1260
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setEnabled(Z)V
  :L1
  .line 1264
    return-void
  :L2
  .line 1257
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
.end method

.method public setOnTriggerListener(Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;)V
  .registers 2
  .prologue
  .line 1177
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mOnTriggerListener:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$OnTriggerListener;
  .line 1178
    return-void
.end method

.method public setTargetDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 600
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptionsResourceId:I
  .line 601
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 602
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 604
    return-void
.end method

.method public setTargetResources(I)V
  .registers 3
  .prologue
  .line 582
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mAnimatingTargets:Z
    if-eqz v0, :L1
  .line 584
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mNewTargetResources:I
  :L0
  .line 588
    return-void
  :L1
  .line 586
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->internalSetTargetResources(I)V
    goto :L0
.end method

.method public setVibrateEnabled(Z)V
  .registers 4
  .prologue
  .line 642
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 643
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrator:Landroid/os/Vibrator;
  :L0
  .line 647
    return-void
  :L1
  .line 645
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mVibrator:Landroid/os/Vibrator;
    goto :L0
.end method

.method public suspendAnimations()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mWaveAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->setSuspended(Z)V
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mTargetAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->setSuspended(Z)V
  .line 268
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->mGlowAnimations:Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$AnimationBundle;->setSuspended(Z)V
  .line 269
    return-void
.end method
