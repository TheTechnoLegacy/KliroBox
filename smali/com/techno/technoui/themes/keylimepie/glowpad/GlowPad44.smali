.class public Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
.super Landroid/view/View;
.source "GlowPad44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;,
    Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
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

.field private final static TAG:Ljava/lang/String; = "GlowPad44"

.field private final static TAP_RADIUS_SCALE_ACCESSIBILITY_ENABLED:F = 1.3F

.field private final static TARGET_SCALE_COLLAPSED:F = 0.8F

.field private final static TARGET_SCALE_EXPANDED:F = 1.0F

.field private final static WAVE_ANIMATION_DURATION:I = 1000

.field private mActiveTarget:I

.field private mAllowScaling:Z

.field private mAlwaysTrackFinger:Z

.field private mAnimatingTargets:Z

.field private mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;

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

.field private mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;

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

.field private mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;

.field private mOuterRadius:F

.field private mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;

.field private mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;

.field private mPointerId:I

.field private mResetListener:Landroid/animation/Animator$AnimatorListener;

.field private mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;

.field private mRingScaleFactor:F

.field private mSnapMargin:F

.field private mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;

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

.field private mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;

.field private mWaveCenterX:F

.field private mWaveCenterY:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 206
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 207
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 14
  .prologue
    const/4 v8, 3
    const/4 v2, 0
    const/4 v10, 0
    const/4 v3, 1
    const/4 v1, 0
  .line 210
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 94
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
  .line 95
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
  .line 96
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
  .line 97
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
  .line 105
    iput v8, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFeedbackCount:I
  .line 106
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrationDuration:I
  .line 108
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
  .line 114
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
  .line 117
    iput v10, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
  .line 118
    iput v10, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
  .line 119
    iput v10, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFirstItemOffset:F
  .line 120
    iput-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMagneticTargets:Z
  .line 160
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mResetListener:Landroid/animation/Animator$AnimatorListener;
  .line 167
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$2;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
  .line 175
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$3;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 182
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$4;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
  .line 198
    const/16 v0, 48
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGravity:I
  .line 199
    iput-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInitialLayout:Z
  .line 211
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
  .line 214
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;
    const/16 v5, 16
    new-array v5, v5, [Ljava/lang/String;
    const-string v6, "innerRadius"
    aput-object v6, v5, v1
    const-string v6, "outerRadius"
    aput-object v6, v5, v3
    const/4 v6, 2
    const-string v7, "snapMargin"
    aput-object v7, v5, v6
    const-string v6, "firstItemOffset"
    aput-object v6, v5, v8
    const/4 v6, 4
    const-string v7, "vibrationDuration"
    aput-object v7, v5, v6
    const/4 v6, 5
    const-string v7, "feedbackCount"
    aput-object v7, v5, v6
    const/4 v6, 6
    const-string v7, "allowScaling"
    aput-object v7, v5, v6
    const/4 v6, 7
    const-string v7, "handleDrawable"
    aput-object v7, v5, v6
    const/16 v6, 8
    const-string v7, "outerRingDrawable"
    aput-object v7, v5, v6
    const/16 v6, 9
    const-string v7, "alwaysTrackFinger"
    aput-object v7, v5, v6
    const/16 v6, 10
    const-string v7, "magneticTargets"
    aput-object v7, v5, v6
    const/16 v6, 11
    const-string v7, "pointDrawable"
    aput-object v7, v5, v6
    const/16 v6, 12
    const-string v7, "glowRadius"
    aput-object v7, v5, v6
    const/16 v6, 13
    const-string v7, "targetDrawables"
    aput-object v7, v5, v6
    const/16 v6, 14
    const-string v7, "targetDescriptions"
    aput-object v7, v5, v6
    const/16 v6, 15
    const-string v7, "directionDescriptions"
    aput-object v7, v5, v6
    invoke-direct { v0, p1, p2, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V
  .line 218
    iget-object v5, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->a:Landroid/content/res/TypedArray;
  .line 219
    iget-object v6, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->ix:[I
  .line 220
    aget v0, v6, v1
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInnerRadius:F
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInnerRadius:F
  .line 221
    aget v0, v6, v3
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
  .line 222
    const/4 v0, 2
    aget v0, v6, v0
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
  .line 223
    aget v0, v6, v8
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFirstItemOffset:F
    float-to-double v8, v7
  .line 224
    invoke-static { v8, v9 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v8
    double-to-float v7, v8
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v0
    float-to-double v8, v0
  .line 223
    invoke-static { v8, v9 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v8
    double-to-float v0, v8
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFirstItemOffset:F
  .line 225
    const/4 v0, 4
    aget v0, v6, v0
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrationDuration:I
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrationDuration:I
  .line 226
    const/4 v0, 5
    aget v0, v6, v0
    iget v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFeedbackCount:I
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFeedbackCount:I
  .line 227
    const/4 v0, 6
    aget v0, v6, v0
    invoke-virtual { v5, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAllowScaling:Z
  .line 228
    const/4 v0, 7
    aget v0, v6, v0
    invoke-virtual { v5, v0 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v0
  .line 229
    new-instance v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    if-eqz v0, :L4
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I
  :L0
    invoke-direct { v7, v4, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
    iput-object v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 231
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const/16 v7, 8
    aget v7, v6, v7
    invoke-direct { p0, v5, v7 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getResourceId(Landroid/content/res/TypedArray;I)I
    move-result v7
    invoke-direct { v0, v4, v7 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 233
    const/16 v0, 9
    aget v0, v6, v0
    invoke-virtual { v5, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAlwaysTrackFinger:Z
  .line 234
    const/16 v0, 10
    aget v0, v6, v0
    iget-boolean v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMagneticTargets:Z
    invoke-virtual { v5, v0, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMagneticTargets:Z
  .line 236
    const/16 v0, 11
    aget v0, v6, v0
    invoke-direct { p0, v5, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getResourceId(Landroid/content/res/TypedArray;I)I
    move-result v0
  .line 237
    if-eqz v0, :L5
    invoke-virtual { v4, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
  .line 238
    const/16 v2, 12
    aget v2, v6, v2
    invoke-virtual { v5, v2, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowRadius:F
  .line 240
    new-instance v2, Landroid/util/TypedValue;
    invoke-direct { v2 }, Landroid/util/TypedValue;-><init>()V
  .line 243
    const/16 v4, 13
    aget v4, v6, v4
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v4
    if-eqz v4, :L2
  .line 244
    iget v4, v2, Landroid/util/TypedValue;->resourceId:I
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->internalSetTargetResources(I)V
  :L2
  .line 246
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    if-eqz v4, :L3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-nez v4, :L6
  :L3
  .line 247
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify at least one target drawable"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
    move v0, v1
  .line 229
    goto :L0
  :L5
    move-object v0, v2
  .line 237
    goto :L1
  :L6
  .line 251
    const/16 v4, 14
    aget v4, v6, v4
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v4
    if-eqz v4, :L8
  .line 252
    iget v4, v2, Landroid/util/TypedValue;->resourceId:I
  .line 253
    if-nez v4, :L7
  .line 254
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify target descriptions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
  .line 256
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setTargetDescriptionsResourceId(I)V
  :L8
  .line 260
    const/16 v4, 15
    aget v4, v6, v4
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v4
    if-eqz v4, :L10
  .line 261
    iget v2, v2, Landroid/util/TypedValue;->resourceId:I
  .line 262
    if-nez v2, :L9
  .line 263
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify direction descriptions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L9
  .line 265
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setDirectionDescriptionsResourceId(I)V
  :L10
  .line 268
    invoke-virtual { v5 }, Landroid/content/res/TypedArray;->recycle()V
  .line 270
    new-array v2, v3, [I
    const v4, 16842927
    aput v4, v2, v1
    invoke-virtual { p1, p2, v2 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v2
  .line 271
    const/16 v4, 48
    invoke-virtual { v2, v1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v4
    iput v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGravity:I
  .line 272
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 274
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrationDuration:I
    if-lez v2, :L11
    move v1, v3
  :L11
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setVibrateEnabled(Z)V
  .line 276
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->assignDefaultsIfNeeded()V
  .line 278
    new-instance v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;-><init>(Landroid/graphics/drawable/Drawable;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInnerRadius:F
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->makePointCloud(FF)V
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowRadius:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setRadius(F)V
  .line 281
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)F
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)F
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;IFF)V
  .registers 4
  .prologue
  .line 51
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->dispatchOnFinishFinalAnimation()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)I
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mNewTargetResources:I
    return v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;I)I
  .registers 2
  .prologue
  .line 51
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mNewTargetResources:I
    return p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;I)V
  .registers 2
  .prologue
  .line 51
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->internalSetTargetResources(I)V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;ZZ)V
  .registers 3
  .prologue
  .line 51
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideTargets(ZZ)V
    return-void
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;Z)Z
  .registers 2
  .prologue
  .line 51
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAnimatingTargets:Z
    return p1
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)Lcom/techno/technoui/themes/common/glowpad/PointCloud;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    return-object v0
.end method

.method private announceTargets()V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 1232
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 1233
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
    move v0, v1
  :L0
  .line 1234
    if-ge v0, v3, :L2
  .line 1235
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v4
  .line 1236
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getDirectionDescription(I)Ljava/lang/String;
    move-result-object v5
  .line 1237
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 1238
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 1239
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    aput-object v4, v6, v1
    invoke-static { v5, v6 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
  .line 1240
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 1234
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 1243
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L3
  .line 1244
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L3
  .line 1246
    return-void
.end method

.method private assignDefaultsIfNeeded()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 997
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L0
  .line 998
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
  :L0
  .line 1000
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
    cmpl-float v0, v0, v3
    if-nez v0, :L1
  .line 1001
    const/4 v0, 1
    const/high16 v1, 0x41a00000
  .line 1002
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 1001
    invoke-static { v0, v1, v2 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
  :L1
  .line 1004
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInnerRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L2
  .line 1005
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x41200000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInnerRadius:F
  :L2
  .line 1007
    return-void
.end method

.method private computeInsets(II)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 1010
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getLayoutDirection()I
    move-result v0
  .line 1011
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGravity:I
    invoke-static { v1, v0 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v0
  .line 1013
    and-int/lit8 v1, v0, 7
    packed-switch v1, :L7
  :L0
  .line 1022
    div-int/lit8 v1, p1, 2
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHorizontalInset:I
  :L1
  .line 1025
    and-int/lit8 v0, v0, 112
    sparse-switch v0, :L8
  .line 1034
    div-int/lit8 v0, p2, 2
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVerticalInset:I
  :L2
  .line 1037
    return-void
  :L3
  .line 1015
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHorizontalInset:I
    goto :L1
  :L4
  .line 1018
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHorizontalInset:I
    goto :L1
  :L5
  .line 1027
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVerticalInset:I
    goto :L2
  :L6
  .line 1030
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVerticalInset:I
    goto :L2
  .line 1013
  .line 1025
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
  .line 1047
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAllowScaling:Z
    if-nez v1, :L1
  :L0
  .line 1083
    return v0
  :L1
  .line 1049
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getLayoutDirection()I
    move-result v1
  .line 1050
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGravity:I
    invoke-static { v2, v1 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v2
  .line 1059
    and-int/lit8 v1, v2, 7
    packed-switch v1, :L7
  :L2
  .line 1065
    if-le p1, p3, :L6
  .line 1066
    int-to-float v1, p3
    mul-float/2addr v1, v0
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
    int-to-float v3, v3
    sub-float/2addr v1, v3
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
    sub-int v3, p1, v3
    int-to-float v3, v3
    div-float/2addr v1, v3
  :L3
  .line 1071
    and-int/lit8 v2, v2, 112
    sparse-switch v2, :L8
  .line 1077
    if-le p2, p4, :L4
  .line 1078
    int-to-float v2, p4
    mul-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
    int-to-float v2, v2
    sub-float/2addr v0, v2
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
    sub-int v2, p2, v2
    int-to-float v2, v2
    div-float/2addr v0, v2
  :L4
  .line 1083
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    goto :L0
  :L5
    move v1, v0
  .line 1062
    goto :L3
  :L6
    move v1, v0
    goto :L3
  .line 1059
  .line 1071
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
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 431
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 433
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 431
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 435
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
  .line 436
    return-void
.end method

.method private dispatchOnFinishFinalAnimation()V
  .registers 2
  .prologue
  .line 450
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    if-eqz v0, :L0
  .line 451
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;->onFinishFinalAnimation()V
  :L0
  .line 453
    return-void
.end method

.method private dispatchTriggerEvent(I)V
  .registers 3
  .prologue
  .line 443
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->vibrate()V
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    if-eqz v0, :L0
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;->onTrigger(Landroid/view/View;I)V
  :L0
  .line 447
    return-void
.end method

.method private dist2(FF)F
  .registers 5
  .prologue
  .line 1218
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
  .line 456
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
  .line 457
    const/4 v0, -1
    if-eq v3, v0, :L2
    move v0, v1
  :L0
  .line 459
    if-eqz v0, :L3
  .line 462
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->highlightSelected(I)V
  .line 465
    const/16 v0, 1200
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mResetListener:Landroid/animation/Animator$AnimatorListener;
    invoke-direct { p0, v5, v0, v4, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 466
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->dispatchTriggerEvent(I)V
  .line 467
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAlwaysTrackFinger:Z
    if-nez v0, :L1
  .line 469
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->stop()V
  :L1
  .line 477
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setGrabbedState(I)V
  .line 478
    return-void
  :L2
    move v0, v2
  .line 457
    goto :L0
  :L3
  .line 473
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
    invoke-direct { p0, v5, v2, v4, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 474
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideTargets(ZZ)V
    goto :L1
.end method

.method private dump()V
  .registers 4
  .prologue
  .line 289
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Outer Radius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 290
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "SnapMargin = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 291
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "FeedbackCount = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFeedbackCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 292
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "VibrationDuration = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrationDuration:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 293
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "GlowRadius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 294
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterX = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 295
    const-string v0, "GlowPad44"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterY = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 296
    return-void
.end method

.method private getAngle(FI)F
  .registers 5
  .prologue
  .line 1184
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFirstItemOffset:F
    int-to-float v1, p2
    mul-float/2addr v1, p1
    add-float/2addr v0, v1
    return v0
.end method

.method private getDirectionDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 1261
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 1262
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
  .line 1263
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 1264
    const-string v0, "GlowPad44"
    const-string v1, "The number of target drawables must be equal to the number of direction descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1266
    const/4 v0, 0
  :L1
  .line 1269
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private getResourceId(Landroid/content/res/TypedArray;I)I
  .registers 4
  .prologue
  .line 284
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v0
  .line 285
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    return v0
  :L1
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I
    goto :L0
.end method

.method private getRingHeight()F
  .registers 5
  .prologue
  .line 1108
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    return v0
.end method

.method private getRingWidth()F
  .registers 5
  .prologue
  .line 1104
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    return v0
.end method

.method private getScaledGlowRadiusSquared()F
  .registers 3
  .prologue
  .line 1223
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 1224
    const v0, 1067869798
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowRadius:F
    mul-float/2addr v0, v1
  :L0
  .line 1228
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->square(F)F
    move-result v0
    return v0
  :L1
  .line 1226
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowRadius:F
    goto :L0
.end method

.method private getSliceAngle()F
  .registers 5
  .prologue
  .line 1188
    const-wide v0, -4604611780675359464L
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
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
  .line 1249
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 1250
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
  .line 1251
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 1252
    const-string v0, "GlowPad44"
    const-string v1, "The number of target drawables must be equal to the number of target descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1254
    const/4 v0, 0
  :L1
  .line 1257
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private handleCancel(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
    const/4 v1, -1
  .line 832
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
  .line 834
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointerId:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
  .line 835
    if-ne v0, v1, :L0
    const/4 v0, 0
  :L0
  .line 836
    const/4 v1, 5
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
  .line 837
    return-void
.end method

.method private handleDown(Landroid/view/MotionEvent;)V
  .registers 6
  .prologue
  .line 808
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 809
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
  .line 810
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v2
  .line 811
    const/4 v3, 1
    invoke-direct { p0, v3, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
  .line 812
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->trySwitchToFirstTouchState(FF)Z
    move-result v3
    if-nez v3, :L1
  .line 813
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDragging:Z
  :L0
  .line 818
    return-void
  :L1
  .line 815
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointerId:I
  .line 816
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateGlowPosition(FF)V
    goto :L0
.end method

.method private handleMove(Landroid/view/MotionEvent;)V
  .registers 30
  .prologue
  .line 840
    const/4 v4, -1
  .line 841
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v10
  .line 842
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
  .line 843
    invoke-virtual { v11 }, Ljava/util/ArrayList;->size()I
    move-result v12
  .line 844
    const/4 v8, 0
  .line 845
    const/4 v3, 0
  .line 846
    const/4 v6, 0
  .line 847
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointerId:I
    move-object/from16 v0, p1
    invoke-virtual { v0, v2 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v13
  .line 849
    const/4 v2, -1
    if-ne v13, v2, :L1
  :L0
  .line 938
    return-void
  :L1
  .line 853
    const/4 v2, 0
    move v7, v2
    move v5, v3
    move v9, v8
  :L2
    add-int/lit8 v2, v10, 1
    if-ge v7, v2, :L19
  .line 854
    if-ge v7, v10, :L13
    move-object/from16 v0, p1
    invoke-virtual { v0, v13, v7 }, Landroid/view/MotionEvent;->getHistoricalX(II)F
    move-result v2
    move v5, v2
  :L3
  .line 856
    if-ge v7, v10, :L14
    move-object/from16 v0, p1
    invoke-virtual { v0, v13, v7 }, Landroid/view/MotionEvent;->getHistoricalY(II)F
    move-result v2
  :L4
  .line 859
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    sub-float v14, v5, v3
  .line 860
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    sub-float v15, v2, v3
  .line 861
    move-object/from16 v0, p0
    invoke-direct { v0, v14, v15 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->dist2(FF)F
    move-result v3
    float-to-double v8, v3
    invoke-static { v8, v9 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v8
    double-to-float v3, v8
  .line 862
    move-object/from16 v0, p0
    iget v8, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    cmpl-float v8, v3, v8
    if-lez v8, :L15
    move-object/from16 v0, p0
    iget v8, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    div-float v3, v8, v3
  :L5
  .line 863
    mul-float v9, v14, v3
  .line 864
    mul-float v8, v15, v3
  .line 865
    neg-float v3, v15
    float-to-double v0, v3
    move-wide/from16 v16, v0
    float-to-double v0, v14
    move-wide/from16 v18, v0
    invoke-static/range { v16 .. v19 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v16
  .line 867
    move-object/from16 v0, p0
    iget-boolean v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDragging:Z
    if-nez v3, :L6
  .line 868
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->trySwitchToFirstTouchState(FF)Z
  :L6
  .line 871
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDragging:Z
    if-eqz v2, :L17
  .line 873
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v2, v3
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mSnapMargin:F
    sub-float/2addr v2, v3
  .line 874
    mul-float v18, v2, v2
  .line 876
    const/4 v5, 0
    move v3, v6
  :L7
    if-ge v5, v12, :L18
  .line 877
    invoke-virtual { v11, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 879
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFirstItemOffset:F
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
  .line 880
    move-object/from16 v0, p0
    iget v6, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFirstItemOffset:F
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
  .line 881
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->isEnabled()Z
    move-result v2
    if-eqz v2, :L27
  .line 882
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
  .line 888
    if-eqz v2, :L27
    move-object/from16 v0, p0
    invoke-direct { v0, v14, v15 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->dist2(FF)F
    move-result v2
    cmpl-float v2, v2, v18
    if-lez v2, :L27
  .line 890
    move-wide/from16 v0, v16
    neg-double v2, v0
    double-to-float v2, v2
    move v4, v5
  :L12
  .line 876
    add-int/lit8 v5, v5, 1
    move v3, v2
    goto/16 :L7
  :L13
  .line 855
    move-object/from16 v0, p1
    invoke-virtual { v0, v13 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    move v5, v2
    goto/16 :L3
  :L14
  .line 857
    move-object/from16 v0, p1
    invoke-virtual { v0, v13 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v2
    goto/16 :L4
  :L15
  .line 862
    const/high16 v3, 0x3f800000
    goto/16 :L5
  :L16
  .line 882
    const/4 v2, 0
    goto :L11
  :L17
    move v3, v6
  :L18
  .line 853
    add-int/lit8 v2, v7, 1
    move v7, v2
    move v6, v3
    move v5, v8
    goto/16 :L2
  :L19
  .line 899
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDragging:Z
    if-eqz v2, :L0
  .line 903
    const/4 v2, -1
    if-eq v4, v2, :L26
  .line 904
    const/4 v2, 4
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v9, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
  .line 905
    move-object/from16 v0, p0
    invoke-direct { v0, v9, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateGlowPosition(FF)V
  :L20
  .line 911
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
    if-eq v2, v4, :L25
  .line 913
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
    const/4 v3, -1
    if-eq v2, v3, :L22
  .line 914
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 915
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->hasState([I)Z
    move-result v3
    if-eqz v3, :L21
  .line 916
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  :L21
  .line 918
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMagneticTargets:Z
    if-eqz v2, :L22
  .line 919
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    move-object/from16 v0, p0
    iget v5, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v3, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPosition(IFF)V
  :L22
  .line 923
    const/4 v2, -1
    if-eq v4, v2, :L25
  .line 924
    invoke-virtual { v11, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 925
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->hasState([I)Z
    move-result v3
    if-eqz v3, :L23
  .line 926
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  :L23
  .line 928
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMagneticTargets:Z
    if-eqz v2, :L24
  .line 929
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    move-object/from16 v0, p0
    invoke-direct { v0, v4, v2, v3, v6 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPosition(IFFF)V
  :L24
  .line 931
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "accessibility"
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v2 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v2
    if-eqz v2, :L25
  .line 932
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v2
  .line 933
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L25
  .line 937
    move-object/from16 v0, p0
    iput v4, v0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
    goto/16 :L0
  :L26
  .line 907
    const/4 v2, 3
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v9, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
  .line 908
    move-object/from16 v0, p0
    invoke-direct { v0, v9, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateGlowPosition(FF)V
    goto/16 :L20
  :L27
    move v2, v3
    goto/16 :L12
.end method

.method private handleUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 822
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 823
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointerId:I
    if-ne v1, v2, :L0
  .line 824
    const/4 v1, 5
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
  :L0
  .line 826
    return-void
.end method

.method private hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .registers 13
  .prologue
    const/4 v7, 0
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->cancel()V
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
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
  .line 420
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "alpha"
    aput-object v6, v4, v5
    const/4 v5, 5
  .line 421
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "x"
    aput-object v6, v4, v5
    const/4 v5, 7
  .line 422
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "y"
    aput-object v6, v4, v5
    const/16 v5, 9
  .line 423
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/16 v5, 10
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/16 v5, 11
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 12
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 13
    aput-object p4, v4, v5
  .line 418
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 427
    return-void
.end method

.method private hideTargets(ZZ)V
  .registers 16
  .prologue
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->cancel()V
  .line 498
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAnimatingTargets:Z
  .line 499
    if-eqz p1, :L4
    const/16 v0, 200
    move v4, v0
  :L0
  .line 500
    if-eqz p1, :L5
    const/16 v0, 200
    move v3, v0
  :L1
  .line 502
    if-eqz p2, :L6
  .line 503
    const/high16 v0, 0x3f800000
    move v1, v0
  :L2
  .line 504
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 505
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeOut:Landroid/animation/TimeInterpolator;
  .line 506
    const/4 v0, 0
    move v2, v0
  :L3
    if-ge v2, v5, :L7
  .line 507
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 508
    sget-object v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 509
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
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
  .line 511
    invoke-static { v12 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/4 v11, 4
    const-string v12, "scaleX"
    aput-object v12, v10, v11
    const/4 v11, 5
  .line 512
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/4 v11, 6
    const-string v12, "scaleY"
    aput-object v12, v10, v11
    const/4 v11, 7
  .line 513
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/16 v11, 8
    const-string v12, "delay"
    aput-object v12, v10, v11
    const/16 v11, 9
  .line 514
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    aput-object v12, v10, v11
    const/16 v11, 10
    const-string v12, "onUpdate"
    aput-object v12, v10, v11
    const/16 v11, 11
    iget-object v12, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v12, v10, v11
  .line 509
    invoke-static { v0, v8, v9, v10 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v7, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 506
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L3
  :L4
  .line 499
    const/4 v0, 0
    move v4, v0
    goto :L0
  :L5
  .line 500
    const/4 v0, 0
    move v3, v0
    goto :L1
  :L6
  .line 503
    const v0, 1061997773
    move v1, v0
    goto :L2
  :L7
  .line 518
    if-eqz p2, :L9
  .line 519
    const/high16 v0, 0x3f800000
  :L8
  .line 520
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    mul-float/2addr v0, v1
  .line 521
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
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
  .line 523
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v7, v6
    const/4 v6, 4
    const-string v8, "scaleX"
    aput-object v8, v7, v6
    const/4 v6, 5
  .line 524
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v7, v6
    const/4 v6, 6
    const-string v8, "scaleY"
    aput-object v8, v7, v6
    const/4 v6, 7
  .line 525
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    aput-object v0, v7, v6
    const/16 v0, 8
    const-string v6, "delay"
    aput-object v6, v7, v0
    const/16 v0, 9
  .line 526
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v7, v0
    const/16 v0, 10
    const-string v3, "onUpdate"
    aput-object v3, v7, v0
    const/16 v0, 11
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v3, v7, v0
    const/16 v0, 12
    const-string v3, "onComplete"
    aput-object v3, v7, v0
    const/16 v0, 13
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v3, v7, v0
  .line 521
    invoke-static { v2, v4, v5, v7 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 530
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 531
    return-void
  :L9
  .line 519
    const/high16 v0, 0x3f000000
    goto :L8
.end method

.method private hideUnselected(I)V
  .registers 5
  .prologue
  .line 487
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 488
    if-eq v1, p1, :L1
  .line 489
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  :L1
  .line 487
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 492
    return-void
.end method

.method private highlightSelected(I)V
  .registers 4
  .prologue
  .line 482
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v1, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_ACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 483
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideUnselected(I)V
  .line 484
    return-void
.end method

.method private internalSetTargetResources(I)V
  .registers 9
  .prologue
  .line 587
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->loadDrawableArray(I)Ljava/util/ArrayList;
    move-result-object v4
  .line 588
    iput-object v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
  .line 589
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetResourceId:I
  .line 591
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v3
  .line 592
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v2
  .line 593
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 594
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v5, :L1
  .line 595
    invoke-virtual { v4, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 596
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v6
    invoke-static { v3, v6 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 597
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 594
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 599
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
    if-ne v0, v3, :L2
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
    if-eq v0, v2, :L4
  :L2
  .line 600
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
  .line 601
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
  .line 602
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->requestLayout()V
  :L3
  .line 607
    return-void
  :L4
  .line 604
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPositions(FF)V
  .line 605
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updatePointCloudPosition(FF)V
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
  .line 1273
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v1
  .line 1274
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->length()I
    move-result v2
  .line 1275
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 1276
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L1
  .line 1277
    invoke-virtual { v1, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v4
  .line 1278
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 1276
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 1280
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 1281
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
  .line 573
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
  .line 574
    invoke-virtual { v3, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v4
  .line 575
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->length()I
    move-result v5
  .line 576
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6, v5 }, Ljava/util/ArrayList;-><init>(I)V
    move v2, v1
  :L0
  .line 577
    if-ge v2, v5, :L3
  .line 578
    invoke-virtual { v4, v2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v0
  .line 579
    new-instance v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    if-eqz v0, :L2
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I
  :L1
    invoke-direct { v7, v3, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
  .line 580
    invoke-virtual { v6, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 577
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L2
    move v0, v1
  .line 579
    goto :L1
  :L3
  .line 582
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->recycle()V
  .line 583
    return-object v6
.end method

.method private replaceTargetDrawables(Landroid/content/res/Resources;II)Z
  .registers 10
  .prologue
    const/4 v0, 0
  .line 1316
    if-eqz p2, :L0
    if-nez p3, :L2
  :L0
    move v1, v0
  :L1
  .line 1335
    return v1
  :L2
  .line 1321
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
  .line 1322
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v4
    move v2, v0
    move v1, v0
  :L3
  .line 1323
    if-ge v2, v4, :L5
  .line 1324
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1325
    if-eqz v0, :L6
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v5
    if-ne v5, p2, :L6
  .line 1326
    invoke-virtual { v0, p1, p3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setDrawable(Landroid/content/res/Resources;I)V
  .line 1327
    const/4 v0, 1
  :L4
  .line 1323
    add-int/lit8 v2, v2, 1
    move v1, v0
    goto :L3
  :L5
  .line 1331
    if-eqz v1, :L1
  .line 1332
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->requestLayout()V
    goto :L1
  :L6
    move v0, v1
    goto :L4
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 345
  .line 346
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 347
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 358
    return p2
  :L1
  .line 352
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    goto :L0
  .line 347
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
  .line 967
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGrabbedState:I
    if-eq p1, v0, :L2
  .line 968
    if-eqz p1, :L0
  .line 969
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->vibrate()V
  :L0
  .line 971
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGrabbedState:I
  .line 972
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    if-eqz v0, :L2
  .line 973
    if-nez p1, :L3
  .line 974
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;->onReleased(Landroid/view/View;I)V
  :L1
  .line 978
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L2
  .line 981
    return-void
  :L3
  .line 976
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;->onGrabbed(Landroid/view/View;I)V
    goto :L1
.end method

.method private showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .registers 12
  .prologue
  .line 405
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->cancel()V
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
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
  .line 408
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "alpha"
    aput-object v6, v4, v5
    const/4 v5, 5
  .line 409
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 9
    aput-object p4, v4, v5
  .line 406
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 413
    return-void
.end method

.method private showTargets(Z)V
  .registers 13
  .prologue
  .line 534
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->stop()V
  .line 535
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAnimatingTargets:Z
  .line 536
    if-eqz p1, :L3
    const/16 v0, 50
    move v3, v0
  :L0
  .line 537
    if-eqz p1, :L4
    const/16 v0, 200
    move v1, v0
  :L1
  .line 538
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 539
    const/4 v0, 0
    move v2, v0
  :L2
    if-ge v2, v4, :L5
  .line 540
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 541
    sget-object v5, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 542
    iget-object v5, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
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
  .line 544
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/4 v9, 4
    const-string v10, "scaleX"
    aput-object v10, v8, v9
    const/4 v9, 5
    const/high16 v10, 0x3f800000
  .line 545
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/4 v9, 6
    const-string v10, "scaleY"
    aput-object v10, v8, v9
    const/4 v9, 7
    const/high16 v10, 0x3f800000
  .line 546
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/16 v9, 8
    const-string v10, "delay"
    aput-object v10, v8, v9
    const/16 v9, 9
  .line 547
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v10
    aput-object v10, v8, v9
    const/16 v9, 10
    const-string v10, "onUpdate"
    aput-object v10, v8, v9
    const/16 v9, 11
    iget-object v10, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v10, v8, v9
  .line 542
    invoke-static { v0, v6, v7, v8 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v5, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 539
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L2
  :L3
  .line 536
    const/4 v0, 0
    move v3, v0
    goto :L0
  :L4
  .line 537
    const/4 v0, 0
    move v1, v0
    goto :L1
  :L5
  .line 551
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    const/high16 v2, 0x3f800000
    mul-float/2addr v0, v2
  .line 552
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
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
  .line 554
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v1, v5
    const/4 v5, 4
    const-string v8, "scaleX"
    aput-object v8, v1, v5
    const/4 v5, 5
  .line 555
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v1, v5
    const/4 v5, 6
    const-string v8, "scaleY"
    aput-object v8, v1, v5
    const/4 v5, 7
  .line 556
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    aput-object v0, v1, v5
    const/16 v0, 8
    const-string v5, "delay"
    aput-object v5, v1, v0
    const/16 v0, 9
  .line 557
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v1, v0
    const/16 v0, 10
    const-string v3, "onUpdate"
    aput-object v3, v1, v0
    const/16 v0, 11
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v3, v1, v0
    const/16 v0, 12
    const-string v3, "onComplete"
    aput-object v3, v1, v0
    const/16 v0, 13
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v3, v1, v0
  .line 552
    invoke-static { v4, v6, v7, v1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 561
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 562
    return-void
.end method

.method private square(F)F
  .registers 3
  .prologue
  .line 1214
    mul-float v0, p1, p1
    return v0
.end method

.method private startBackgroundAnimation(IF)V
  .registers 9
  .prologue
  .line 746
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 747
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAlwaysTrackFinger:Z
    if-eqz v1, :L1
    if-eqz v0, :L1
  .line 748
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    if-eqz v1, :L0
  .line 749
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 751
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
  .line 753
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v1, v4
    const/4 v4, 4
    const-string v5, "delay"
    aput-object v5, v1, v4
    const/4 v4, 5
    const/16 v5, 50
  .line 754
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v1, v4
  .line 751
    invoke-static { v0, v2, v3, v1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 755
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  :L1
  .line 757
    return-void
.end method

.method private startWaveAnimation()V
  .registers 10
  .prologue
    const/4 v8, 0
    const/high16 v7, 0x40000000
  .line 711
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->cancel()V
  .line 712
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 713
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v7
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setRadius(F)V
  .line 714
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const-wide/16 v2, 1000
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
  .line 716
    invoke-static { v8 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "radius"
    aput-object v6, v4, v5
    const/4 v5, 5
    iget v6, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v6, v7
  .line 717
    invoke-static { v6 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 9
    new-instance v6, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$5;
    invoke-direct { v6, p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$5;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
    aput-object v6, v4, v5
  .line 714
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 726
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 727
    return-void
.end method

.method private stopAndHideWaveAnimation()V
  .registers 3
  .prologue
  .line 706
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->cancel()V
  .line 707
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 708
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
  .line 362
    packed-switch p1, :L7
  :L0
  .line 401
    return-void
  :L1
  .line 364
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->deactivateTargets()V
  .line 365
    invoke-direct { p0, v1, v1, v2, v4 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 366
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->startBackgroundAnimation(IF)V
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v1, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 368
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
    goto :L0
  :L2
  .line 372
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->startBackgroundAnimation(IF)V
    goto :L0
  :L3
  .line 376
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 377
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->deactivateTargets()V
  .line 378
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->showTargets(Z)V
  .line 379
    const/16 v0, 200
    invoke-direct { p0, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->startBackgroundAnimation(IF)V
  .line 380
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setGrabbedState(I)V
  .line 381
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 382
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->announceTargets()V
    goto :L0
  :L4
  .line 387
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 388
    invoke-direct { p0, v1, v1, v3, v4 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
    goto :L0
  :L5
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 394
    invoke-direct { p0, v1, v1, v2, v4 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
    goto :L0
  :L6
  .line 398
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->doFinish()V
    goto :L0
  .line 362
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
  .line 984
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
    sub-float v1, p1, v1
  .line 985
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
    sub-float v2, p2, v2
  .line 986
    iget-boolean v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAlwaysTrackFinger:Z
    if-nez v3, :L0
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->dist2(FF)F
    move-result v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getScaledGlowRadiusSquared()F
    move-result v4
    cmpg-float v3, v3, v4
    if-gtz v3, :L2
  :L0
  .line 988
    const/4 v3, 2
    invoke-direct { p0, v3, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->switchToState(IFF)V
  .line 989
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateGlowPosition(FF)V
  .line 990
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDragging:Z
  :L1
  .line 993
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private updateGlowPosition(FF)V
  .registers 7
  .prologue
    const/high16 v3, 0x3f800000
  .line 799
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getX()F
    move-result v0
    sub-float v0, p1, v0
  .line 800
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getY()F
    move-result v1
    sub-float v1, p2, v1
  .line 801
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    div-float v2, v3, v2
    mul-float/2addr v0, v2
  .line 802
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    div-float v2, v3, v2
    mul-float/2addr v1, v2
  .line 803
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v2, v2, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getX()F
    move-result v3
    add-float/2addr v0, v3
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setX(F)V
  .line 804
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getY()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setY(F)V
  .line 805
    return-void
.end method

.method private updatePointCloudPosition(FF)V
  .registers 4
  .prologue
  .line 1192
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->setCenter(FF)V
  .line 1193
    return-void
.end method

.method private updateTargetPosition(IFF)V
  .registers 5
  .prologue
  .line 1151
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getSliceAngle()F
    move-result v0
    invoke-direct { p0, v0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getAngle(FI)F
    move-result v0
  .line 1152
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPosition(IFFF)V
  .line 1153
    return-void
.end method

.method private updateTargetPosition(IFFF)V
  .registers 11
  .prologue
    const/high16 v2, 0x40000000
  .line 1156
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getRingWidth()F
    move-result v0
    div-float v1, v0, v2
  .line 1157
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getRingHeight()F
    move-result v0
    div-float v2, v0, v2
  .line 1158
    if-ltz p1, :L0
  .line 1159
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
  .line 1160
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1161
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1162
    invoke-virtual { v0, p3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1163
    float-to-double v4, p4
    invoke-static { v4, v5 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v4
    double-to-float v3, v4
    mul-float/2addr v1, v3
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setX(F)V
  .line 1164
    float-to-double v4, p4
    invoke-static { v4, v5 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v4
    double-to-float v1, v4
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setY(F)V
  :L0
  .line 1166
    return-void
.end method

.method private updateTargetPositions(FF)V
  .registers 4
  .prologue
  .line 1169
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPositions(FFZ)V
  .line 1170
    return-void
.end method

.method private updateTargetPositions(FFZ)V
  .registers 8
  .prologue
  .line 1173
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v1
  .line 1174
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getSliceAngle()F
    move-result v2
  .line 1176
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L3
  .line 1177
    if-eqz p3, :L1
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mActiveTarget:I
    if-eq v0, v3, :L2
  :L1
  .line 1178
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getAngle(FI)F
    move-result v3
    invoke-direct { p0, v0, p1, p2, v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPosition(IFFF)V
  :L2
  .line 1176
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 1181
    return-void
.end method

.method private vibrate()V
  .registers 5
  .prologue
    const/4 v0, 1
  .line 565
  .line 566
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "haptic_feedback_enabled"
  .line 565
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-eqz v1, :L2
  :L0
  .line 567
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrator:Landroid/os/Vibrator;
    if-eqz v1, :L1
    if-eqz v0, :L1
  .line 568
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrator:Landroid/os/Vibrator;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrationDuration:I
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/os/Vibrator;->vibrate(J)V
  :L1
  .line 570
    return-void
  :L2
  .line 565
    const/4 v0, 0
    goto :L0
.end method

.method public getDirectionDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 666
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptionsResourceId:I
    return v0
.end method

.method public getResourceIdForTarget(I)I
  .registers 3
  .prologue
  .line 1285
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1286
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
  .line 339
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getScaledSuggestedMinimumWidth()I
  .registers 5
  .prologue
  .line 331
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 0x40000000
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v2, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 4
  .prologue
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 4
  .prologue
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRadius:F
    mul-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method public getTargetDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 645
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptionsResourceId:I
    return v0
.end method

.method public getTargetPosition(I)I
  .registers 4
  .prologue
  .line 1305
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L3
  .line 1306
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1307
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v0
    if-ne v0, p1, :L2
  :L1
  .line 1311
    return v1
  :L2
  .line 1305
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 1311
    const/4 v1, -1
    goto :L1
.end method

.method public getTargetResourceId()I
  .registers 2
  .prologue
  .line 624
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetResourceId:I
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 5
  .prologue
  .line 1197
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->draw(Landroid/graphics/Canvas;)V
  .line 1198
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 1199
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 1200
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L2
  .line 1201
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1202
    if-eqz v0, :L1
  .line 1203
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  :L1
  .line 1200
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 1206
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 1207
    return-void
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v2, 1
  .line 942
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 943
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 944
    packed-switch v0, :L5
  :L0
  .line 955
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 956
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 958
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
  .line 959
    return v2
  :L2
  .line 946
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 949
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 952
    invoke-virtual { p1, v2 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 944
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
  .line 1113
    invoke-super/range { p0 .. p5 }, Landroid/view/View;->onLayout(ZIIII)V
  .line 1114
    sub-int v0, p4, p2
  .line 1115
    sub-int v1, p5, p3
  .line 1119
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getRingWidth()F
    move-result v2
  .line 1120
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getRingHeight()F
    move-result v3
  .line 1121
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHorizontalInset:I
    int-to-float v4, v4
    int-to-float v0, v0
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetWidth:I
    int-to-float v5, v5
    add-float/2addr v2, v5
  .line 1122
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    div-float/2addr v0, v7
    add-float/2addr v0, v4
  .line 1123
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVerticalInset:I
    int-to-float v2, v2
    int-to-float v1, v1
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mMaxTargetHeight:I
    int-to-float v4, v4
    add-float/2addr v3, v4
  .line 1124
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    div-float/2addr v1, v7
    add-float/2addr v1, v2
  .line 1126
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInitialLayout:Z
    if-eqz v2, :L0
  .line 1127
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->stopAndHideWaveAnimation()V
  .line 1128
    invoke-direct { p0, v6, v6 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideTargets(ZZ)V
  .line 1129
    iput-boolean v6, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mInitialLayout:Z
  :L0
  .line 1132
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1133
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1135
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->setScale(F)V
  .line 1137
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1138
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1140
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateTargetPositions(FF)V
  .line 1141
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updatePointCloudPosition(FF)V
  .line 1142
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->updateGlowPosition(FF)V
  .line 1144
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterX:F
  .line 1145
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveCenterY:F
  .line 1148
    return-void
.end method

.method protected onMeasure(II)V
  .registers 7
  .prologue
  .line 1088
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getSuggestedMinimumWidth()I
    move-result v0
  .line 1089
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getSuggestedMinimumHeight()I
    move-result v1
  .line 1090
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->resolveMeasured(II)I
    move-result v2
  .line 1091
    invoke-direct { p0, p2, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->resolveMeasured(II)I
    move-result v3
  .line 1093
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->computeScaleFactor(IIII)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mRingScaleFactor:F
  .line 1096
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getScaledSuggestedMinimumWidth()I
    move-result v0
  .line 1097
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getScaledSuggestedMinimumHeight()I
    move-result v1
  .line 1099
    sub-int v0, v2, v0
    sub-int v1, v3, v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->computeInsets(II)V
  .line 1100
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->setMeasuredDimension(II)V
  .line 1101
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 1
  .line 761
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
  .line 762
    const/4 v0, 0
  .line 763
    packed-switch v2, :L7
  :L0
  .line 794
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->invalidate()V
  .line 795
    if-eqz v0, :L6
  :L1
    return v1
  :L2
  .line 767
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleDown(Landroid/view/MotionEvent;)V
  .line 768
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 770
    goto :L0
  :L3
  .line 774
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 776
    goto :L0
  :L4
  .line 781
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleMove(Landroid/view/MotionEvent;)V
  .line 782
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleUp(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 784
    goto :L0
  :L5
  .line 788
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleMove(Landroid/view/MotionEvent;)V
  .line 789
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->handleCancel(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 790
    goto :L0
  :L6
  .line 795
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    goto :L1
  .line 763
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
  .line 687
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mFeedbackCount:I
    if-lez v0, :L1
  .line 688
    const/4 v2, 1
  .line 689
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
  .line 692
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->size()I
    move-result v0
    if-lez v0, :L2
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L2
  .line 693
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v4
  .line 694
    const-wide/16 v6, 500
    cmp-long v0, v4, v6
    if-gez v0, :L2
    move v0, v1
  :L0
  .line 699
    if-eqz v0, :L1
  .line 700
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->startWaveAnimation()V
  :L1
  .line 703
    return-void
  :L2
    move v0, v2
    goto :L0
.end method

.method public replaceTargetDrawablesIfPresent(Landroid/content/ComponentName;Ljava/lang/String;I)Z
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L2 .. :L3 } :L5
  .catch Landroid/content/res/Resources$NotFoundException; { :L2 .. :L3 } :L6
  .registers 9
  .prologue
    const/4 v0, 0
  .line 1348
    if-nez p3, :L1
  :L0
  .line 1376
    return v0
  :L1
  .line 1351
    if-eqz p1, :L4
  :L2
  .line 1353
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 1355
    const/16 v2, 128
    invoke-virtual { v1, p1, v2 }, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v2
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;
  .line 1357
    if-eqz v2, :L4
  .line 1358
    invoke-virtual { v2, p2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v2
  .line 1359
    if-eqz v2, :L4
  .line 1360
    invoke-virtual { v1, p1 }, Landroid/content/pm/PackageManager;->getResourcesForActivity(Landroid/content/ComponentName;)Landroid/content/res/Resources;
    move-result-object v1
  .line 1361
    invoke-direct { p0, v1, p3, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->replaceTargetDrawables(Landroid/content/res/Resources;II)Z
  :L3
    move-result v0
  :L4
  .line 1372
    if-nez v0, :L0
  .line 1374
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { p0, v1, p3, p3 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->replaceTargetDrawables(Landroid/content/res/Resources;II)Z
    goto :L0
  :L5
  .line 1364
    move-exception v1
  .line 1365
    const-string v2, "GlowPad44"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Failed to swap drawable; "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 1366
    invoke-virtual { p1 }, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " not found"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 1365
    invoke-static { v2, v3, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L4
  :L6
  .line 1367
    move-exception v1
  .line 1368
    const-string v2, "GlowPad44"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Failed to swap drawable from "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 1369
    invoke-virtual { p1 }, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 1368
    invoke-static { v2, v3, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L4
.end method

.method public reset(Z)V
  .registers 5
  .prologue
    const/4 v2, 0
    const/4 v1, 0
  .line 736
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->stop()V
  .line 737
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->stop()V
  .line 738
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->startBackgroundAnimation(IF)V
  .line 739
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->stopAndHideWaveAnimation()V
  .line 740
    invoke-direct { p0, p1, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideTargets(ZZ)V
  .line 741
    const/4 v0, 0
    invoke-direct { p0, v1, v1, v2, v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 742
    invoke-static { }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->reset()V
  .line 743
    return-void
.end method

.method public resumeAnimations()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->setSuspended(Z)V
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->setSuspended(Z)V
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->setSuspended(Z)V
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->start()V
  .line 311
    return-void
.end method

.method public setDirectionDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 654
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptionsResourceId:I
  .line 655
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 656
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 658
    return-void
.end method

.method public setEnableTarget(IZ)V
  .registers 6
  .prologue
  .line 1290
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 1291
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1292
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v2
    if-ne v2, p1, :L2
  .line 1293
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setEnabled(Z)V
  :L1
  .line 1297
    return-void
  :L2
  .line 1290
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
.end method

.method public setOnTriggerListener(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;)V
  .registers 2
  .prologue
  .line 1210
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mOnTriggerListener:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
  .line 1211
    return-void
.end method

.method public setTargetDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 633
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptionsResourceId:I
  .line 634
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 635
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 637
    return-void
.end method

.method public setTargetResources(I)V
  .registers 3
  .prologue
  .line 615
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mAnimatingTargets:Z
    if-eqz v0, :L1
  .line 617
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mNewTargetResources:I
  :L0
  .line 621
    return-void
  :L1
  .line 619
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->internalSetTargetResources(I)V
    goto :L0
.end method

.method public setVibrateEnabled(Z)V
  .registers 4
  .prologue
  .line 675
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 676
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrator:Landroid/os/Vibrator;
  :L0
  .line 680
    return-void
  :L1
  .line 678
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mVibrator:Landroid/os/Vibrator;
    goto :L0
.end method

.method public suspendAnimations()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mWaveAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->setSuspended(Z)V
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mTargetAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->setSuspended(Z)V
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->mGlowAnimations:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->setSuspended(Z)V
  .line 302
    return-void
.end method
