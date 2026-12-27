.class public Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
.super Landroid/view/View;
.source "Gp41.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;,
    Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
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

.field private final static TAG:Ljava/lang/String; = "Gp41"

.field private final static TAP_RADIUS_SCALE_ACCESSIBILITY_ENABLED:F = 1.3F

.field private final static TARGET_SCALE_COLLAPSED:F = 0.8F

.field private final static TARGET_SCALE_EXPANDED:F = 1.0F

.field private final static WAVE_ANIMATION_DURATION:I = 1350

.field private mActiveTarget:I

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

.field private mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;

.field private mGlowRadius:F

.field private mGrabbedState:I

.field private mGravity:I

.field private mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;

.field private mHorizontalInset:I

.field private mInitialLayout:Z

.field private mInnerRadius:F

.field private mMaxTargetHeight:I

.field private mMaxTargetWidth:I

.field private mNewTargetResources:I

.field private mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;

.field private mOuterRadius:F

.field private mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;

.field private mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;

.field private mResetListener:Landroid/animation/Animator$AnimatorListener;

.field private mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;

.field private mSnapMargin:F

.field private mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;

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

.field private mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;

.field private mWaveCenterX:F

.field private mWaveCenterY:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 201
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 202
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 16
  .prologue
    const/4 v12, 3
    const/4 v11, 0
    const/4 v2, 0
    const/4 v3, 1
    const/4 v1, 0
  .line 205
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 94
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
  .line 95
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
  .line 96
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
  .line 97
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-direct { v0, p0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
  .line 105
    iput v12, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mFeedbackCount:I
  .line 106
    iput v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrationDuration:I
  .line 108
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
  .line 115
    iput v11, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
  .line 116
    iput v11, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
  .line 156
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$1;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mResetListener:Landroid/animation/Animator$AnimatorListener;
  .line 163
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$2;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
  .line 171
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$3;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 178
    new-instance v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$4;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
  .line 194
    const/16 v0, 48
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGravity:I
  .line 195
    iput-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInitialLayout:Z
  .line 206
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
  .line 209
    const/16 v0, 13
    new-array v5, v0, [Ljava/lang/String;
    const-string v0, "innerRadius"
    aput-object v0, v5, v1
    const-string v0, "outerRadius"
    aput-object v0, v5, v3
    const/4 v0, 2
    const-string v6, "snapMargin"
    aput-object v6, v5, v0
    const-string v0, "vibrationDuration"
    aput-object v0, v5, v12
    const/4 v0, 4
    const-string v6, "feedbackCount"
    aput-object v6, v5, v0
    const/4 v0, 5
    const-string v6, "handleDrawable"
    aput-object v6, v5, v0
    const/4 v0, 6
    const-string v6, "outerRingDrawable"
    aput-object v6, v5, v0
    const/4 v0, 7
    const-string v6, "alwaysTrackFinger"
    aput-object v6, v5, v0
    const/16 v0, 8
    const-string v6, "pointDrawable"
    aput-object v6, v5, v0
    const/16 v0, 9
    const-string v6, "glowRadius"
    aput-object v6, v5, v0
    const/16 v0, 10
    const-string v6, "targetDrawables"
    aput-object v6, v5, v0
    const/16 v0, 11
    const-string v6, "targetDescriptions"
    aput-object v6, v5, v0
    const/16 v0, 12
    const-string v6, "directionDescriptions"
    aput-object v6, v5, v0
  .line 212
    array-length v0, v5
    new-array v6, v0, [I
  .line 213
    array-length v0, v5
    new-array v7, v0, [I
    move v0, v1
  :L0
  .line 214
    array-length v8, v5
    if-ge v0, v8, :L1
  .line 215
    aget-object v8, v5, v0
    const-string v9, "attr"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v4, v8, v9, v10 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v8
    aput v8, v6, v0
  .line 216
    aget v8, v6, v0
    aput v8, v7, v0
  .line 214
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 218
    invoke-static { v7 }, Ljava/util/Arrays;->sort([I)V
  .line 219
    array-length v0, v5
    new-array v8, v0, [I
    move v0, v1
  :L2
  .line 220
    array-length v9, v5
    if-ge v0, v9, :L3
  .line 221
    aget v9, v6, v0
    invoke-static { v7, v9 }, Ljava/util/Arrays;->binarySearch([II)I
    move-result v9
    aput v9, v8, v0
  .line 220
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 223
    invoke-virtual { p1, p2, v7 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v5
  .line 224
    aget v0, v8, v1
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInnerRadius:F
    invoke-virtual { v5, v0, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInnerRadius:F
  .line 225
    aget v0, v8, v3
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    invoke-virtual { v5, v0, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
  .line 226
    const/4 v0, 2
    aget v0, v8, v0
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
    invoke-virtual { v5, v0, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
  .line 227
    aget v0, v8, v12
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrationDuration:I
    invoke-virtual { v5, v0, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrationDuration:I
  .line 228
    const/4 v0, 4
    aget v0, v8, v0
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mFeedbackCount:I
    invoke-virtual { v5, v0, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mFeedbackCount:I
  .line 229
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const/4 v6, 5
    aget v6, v8, v6
    invoke-virtual { v5, v6 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v6
    iget v6, v6, Landroid/util/TypedValue;->resourceId:I
    invoke-direct { v0, v4, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 230
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 231
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const/4 v6, 6
    aget v6, v8, v6
    invoke-direct { p0, v5, v6 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getResourceId(Landroid/content/res/TypedArray;I)I
    move-result v6
    invoke-direct { v0, v4, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 233
    const/4 v0, 7
    aget v0, v8, v0
    invoke-virtual { v5, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAlwaysTrackFinger:Z
  .line 235
    const/16 v0, 8
    aget v0, v8, v0
    invoke-direct { p0, v5, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getResourceId(Landroid/content/res/TypedArray;I)I
    move-result v0
  .line 236
    if-eqz v0, :L7
    invoke-virtual { v4, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L4
  .line 237
    const/16 v2, 9
    aget v2, v8, v2
    invoke-virtual { v5, v2, v11 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowRadius:F
  .line 239
    new-instance v2, Landroid/util/TypedValue;
    invoke-direct { v2 }, Landroid/util/TypedValue;-><init>()V
  .line 242
    const/16 v4, 10
    aget v4, v8, v4
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v4
    if-eqz v4, :L5
  .line 243
    iget v4, v2, Landroid/util/TypedValue;->resourceId:I
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->internalSetTargetResources(I)V
  :L5
  .line 245
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    if-eqz v4, :L6
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-nez v4, :L8
  :L6
  .line 246
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify at least one target drawable"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
    move-object v0, v2
  .line 236
    goto :L4
  :L8
  .line 250
    const/16 v4, 11
    aget v4, v8, v4
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v4
    if-eqz v4, :L10
  .line 251
    iget v4, v2, Landroid/util/TypedValue;->resourceId:I
  .line 252
    if-nez v4, :L9
  .line 253
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify target descriptions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L9
  .line 255
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setTargetDescriptionsResourceId(I)V
  :L10
  .line 259
    const/16 v4, 12
    aget v4, v8, v4
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v4
    if-eqz v4, :L12
  .line 260
    iget v2, v2, Landroid/util/TypedValue;->resourceId:I
  .line 261
    if-nez v2, :L11
  .line 262
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify direction descriptions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L11
  .line 264
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setDirectionDescriptionsResourceId(I)V
  :L12
  .line 267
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
    iput v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGravity:I
  .line 272
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 274
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrationDuration:I
    if-lez v2, :L13
    move v1, v3
  :L13
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setVibrateEnabled(Z)V
  .line 276
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->assignDefaultsIfNeeded()V
  .line 278
    new-instance v1, Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-direct { v1, v0 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;-><init>(Landroid/graphics/drawable/Drawable;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInnerRadius:F
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->makePointCloud(FF)V
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowRadius:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setRadius(F)V
  .line 281
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)F
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)F
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;IFF)V
  .registers 4
  .prologue
  .line 51
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->dispatchOnFinishFinalAnimation()V
    return-void
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)I
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mNewTargetResources:I
    return v0
.end method

.method static synthetic access$502(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;I)I
  .registers 2
  .prologue
  .line 51
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mNewTargetResources:I
    return p1
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;I)V
  .registers 2
  .prologue
  .line 51
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->internalSetTargetResources(I)V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;ZZ)V
  .registers 3
  .prologue
  .line 51
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideTargets(ZZ)V
    return-void
.end method

.method static synthetic access$802(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;Z)Z
  .registers 2
  .prologue
  .line 51
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAnimatingTargets:Z
    return p1
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)Lcom/techno/technoui/themes/common/glowpad/PointCloud;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    return-object v0
.end method

.method private announceTargets()V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 1092
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 1093
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
    move v0, v1
  :L0
  .line 1094
    if-ge v0, v3, :L2
  .line 1095
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v4
  .line 1096
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getDirectionDescription(I)Ljava/lang/String;
    move-result-object v5
  .line 1097
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 1098
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 1099
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    aput-object v4, v6, v1
    invoke-static { v5, v6 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
  .line 1100
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 1094
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 1103
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L3
  .line 1104
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L3
  .line 1106
    return-void
.end method

.method private assignDefaultsIfNeeded()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 957
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L0
  .line 958
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
  :L0
  .line 960
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
    cmpl-float v0, v0, v3
    if-nez v0, :L1
  .line 961
    const/4 v0, 1
    const/high16 v1, 0x41a00000
  .line 962
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 961
    invoke-static { v0, v1, v2 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
  :L1
  .line 964
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInnerRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L2
  .line 965
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x41200000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInnerRadius:F
  :L2
  .line 967
    return-void
.end method

.method private computeInsets(II)V
  .registers 6
  .prologue
    const/4 v2, 0
  .line 970
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getLayoutDirection()I
    move-result v0
  .line 971
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGravity:I
    invoke-static { v1, v0 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v0
  .line 973
    and-int/lit8 v1, v0, 7
    packed-switch v1, :L7
  :L0
  .line 982
    div-int/lit8 v1, p1, 2
    iput v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHorizontalInset:I
  :L1
  .line 985
    and-int/lit8 v0, v0, 112
    sparse-switch v0, :L8
  .line 994
    div-int/lit8 v0, p2, 2
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVerticalInset:I
  :L2
  .line 997
    return-void
  :L3
  .line 975
    iput v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHorizontalInset:I
    goto :L1
  :L4
  .line 978
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHorizontalInset:I
    goto :L1
  :L5
  .line 987
    iput v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVerticalInset:I
    goto :L2
  :L6
  .line 990
    iput p2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVerticalInset:I
    goto :L2
  .line 973
  .line 985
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

.method private deactivateTargets()V
  .registers 5
  .prologue
  .line 424
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 425
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 426
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 427
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 425
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 429
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
  .line 430
    return-void
.end method

.method private dispatchOnFinishFinalAnimation()V
  .registers 2
  .prologue
  .line 444
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    if-eqz v0, :L0
  .line 445
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;->onFinishFinalAnimation()V
  :L0
  .line 447
    return-void
.end method

.method private dispatchTriggerEvent(I)V
  .registers 3
  .prologue
  .line 437
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->vibrate()V
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    if-eqz v0, :L0
  .line 439
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;->onTrigger(Landroid/view/View;I)V
  :L0
  .line 441
    return-void
.end method

.method private dist2(FF)F
  .registers 5
  .prologue
  .line 1078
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
  .line 450
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
  .line 451
    const/4 v0, -1
    if-eq v3, v0, :L2
    move v0, v1
  :L0
  .line 453
    if-eqz v0, :L3
  .line 456
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->highlightSelected(I)V
  .line 459
    const/16 v0, 1200
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mResetListener:Landroid/animation/Animator$AnimatorListener;
    invoke-direct { p0, v5, v0, v4, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 460
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->dispatchTriggerEvent(I)V
  .line 461
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAlwaysTrackFinger:Z
    if-nez v0, :L1
  .line 463
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->stop()V
  :L1
  .line 471
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setGrabbedState(I)V
  .line 472
    return-void
  :L2
    move v0, v2
  .line 451
    goto :L0
  :L3
  .line 467
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
    invoke-direct { p0, v5, v2, v4, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 468
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideTargets(ZZ)V
    goto :L1
.end method

.method private dump()V
  .registers 4
  .prologue
  .line 289
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Outer Radius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 290
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "SnapMargin = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 291
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "FeedbackCount = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mFeedbackCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 292
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "VibrationDuration = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrationDuration:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 293
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "GlowRadius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 294
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterX = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 295
    const-string v0, "Gp41"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterY = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 296
    return-void
.end method

.method private getDirectionDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 1121
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 1122
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
  .line 1123
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 1124
    const-string v0, "Gp41"
    const-string v1, "The number of target drawables must be equal to the number of direction descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1126
    const/4 v0, 0
  :L1
  .line 1129
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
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

.method private getScaledGlowRadiusSquared()F
  .registers 3
  .prologue
  .line 1083
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 1084
    const v0, 1067869798
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowRadius:F
    mul-float/2addr v0, v1
  :L0
  .line 1088
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->square(F)F
    move-result v0
    return v0
  :L1
  .line 1086
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowRadius:F
    goto :L0
.end method

.method private getTargetDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 1109
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 1110
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
  .line 1111
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 1112
    const-string v0, "Gp41"
    const-string v1, "The number of target drawables must be equal to the number of target descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 1114
    const/4 v0, 0
  :L1
  .line 1117
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private handleCancel(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 815
    const/4 v0, 5
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
  .line 816
    return-void
.end method

.method private handleDown(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 790
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 791
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 792
    const/4 v2, 1
    invoke-direct { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
  .line 793
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->trySwitchToFirstTouchState(FF)Z
    move-result v2
    if-nez v2, :L1
  .line 794
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDragging:Z
  :L0
  .line 798
    return-void
  :L1
  .line 796
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateGlowPosition(FF)V
    goto :L0
.end method

.method private handleMove(Landroid/view/MotionEvent;)V
  .registers 24
  .prologue
  .line 819
    const/4 v4, -1
  .line 820
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v9
  .line 821
    move-object/from16 v0, p0
    iget-object v10, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
  .line 822
    invoke-virtual { v10 }, Ljava/util/ArrayList;->size()I
    move-result v11
  .line 823
    const/4 v5, 0
  .line 824
    const/4 v3, 0
  .line 825
    const/4 v2, 0
    move v6, v2
  :L0
    add-int/lit8 v2, v9, 1
    if-ge v6, v2, :L15
  .line 826
    if-ge v6, v9, :L10
    move-object/from16 v0, p1
    invoke-virtual { v0, v6 }, Landroid/view/MotionEvent;->getHistoricalX(I)F
    move-result v2
    move v5, v2
  :L1
  .line 827
    if-ge v6, v9, :L11
    move-object/from16 v0, p1
    invoke-virtual { v0, v6 }, Landroid/view/MotionEvent;->getHistoricalY(I)F
    move-result v2
  :L2
  .line 829
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
    sub-float v12, v5, v3
  .line 830
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
    sub-float v13, v2, v3
  .line 831
    move-object/from16 v0, p0
    invoke-direct { v0, v12, v13 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->dist2(FF)F
    move-result v3
    float-to-double v14, v3
    invoke-static { v14, v15 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v14
    double-to-float v3, v14
  .line 832
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    cmpl-float v7, v3, v7
    if-lez v7, :L12
    move-object/from16 v0, p0
    iget v7, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    div-float v3, v7, v3
  :L3
  .line 833
    mul-float v8, v12, v3
  .line 834
    mul-float v7, v13, v3
  .line 835
    neg-float v3, v13
    float-to-double v14, v3
    float-to-double v0, v12
    move-wide/from16 v16, v0
    invoke-static/range { v14 .. v17 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v14
  .line 837
    move-object/from16 v0, p0
    iget-boolean v3, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDragging:Z
    if-nez v3, :L4
  .line 838
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->trySwitchToFirstTouchState(FF)Z
  :L4
  .line 841
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDragging:Z
    if-eqz v2, :L14
  .line 843
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    move-object/from16 v0, p0
    iget v3, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mSnapMargin:F
    sub-float/2addr v2, v3
  .line 844
    mul-float v5, v2, v2
  .line 846
    const/4 v3, 0
  :L5
    if-ge v3, v11, :L14
  .line 847
    invoke-virtual { v10, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 849
    int-to-double v0, v3
    move-wide/from16 v16, v0
    const-wide v18, 4602678819172646912L
    sub-double v16, v16, v18
    const-wide v18, 4611686018427387904L
    mul-double v16, v16, v18
    const-wide v18, 4614256656552045848L
    mul-double v16, v16, v18
    int-to-double v0, v11
    move-wide/from16 v18, v0
    div-double v16, v16, v18
  .line 850
    int-to-double v0, v3
    move-wide/from16 v18, v0
    const-wide v20, 4602678819172646912L
    add-double v18, v18, v20
    const-wide v20, 4611686018427387904L
    mul-double v18, v18, v20
    const-wide v20, 4614256656552045848L
    mul-double v18, v18, v20
    int-to-double v0, v11
    move-wide/from16 v20, v0
    div-double v18, v18, v20
  .line 851
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->isEnabled()Z
    move-result v2
    if-eqz v2, :L23
  .line 852
    cmpl-double v2, v14, v16
    if-lez v2, :L6
    cmpg-double v2, v14, v18
    if-lez v2, :L7
  :L6
    const-wide v20, 4618760256179416344L
    add-double v20, v20, v14
    cmpl-double v2, v20, v16
    if-lez v2, :L13
    const-wide v16, 4618760256179416344L
    add-double v16, v16, v14
    cmpg-double v2, v16, v18
    if-gtz v2, :L13
  :L7
    const/4 v2, 1
  :L8
  .line 856
    if-eqz v2, :L23
    move-object/from16 v0, p0
    invoke-direct { v0, v12, v13 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->dist2(FF)F
    move-result v2
    cmpl-float v2, v2, v5
    if-lez v2, :L23
    move v2, v3
  :L9
  .line 846
    add-int/lit8 v3, v3, 1
    move v4, v2
    goto :L5
  :L10
  .line 826
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    move v5, v2
    goto/16 :L1
  :L11
  .line 827
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    goto/16 :L2
  :L12
  .line 832
    const/high16 v3, 0x3f800000
    goto/16 :L3
  :L13
  .line 852
    const/4 v2, 0
    goto :L8
  :L14
  .line 825
    add-int/lit8 v2, v6, 1
    move v6, v2
    move v3, v7
    move v5, v8
    goto/16 :L0
  :L15
  .line 866
    move-object/from16 v0, p0
    iget-boolean v2, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDragging:Z
    if-nez v2, :L17
  :L16
  .line 899
    return-void
  :L17
  .line 870
    const/4 v2, -1
    if-eq v4, v2, :L22
  .line 871
    const/4 v2, 4
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v5, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
  .line 872
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateGlowPosition(FF)V
  :L18
  .line 878
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
    if-eq v2, v4, :L21
  .line 880
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
    const/4 v3, -1
    if-eq v2, v3, :L19
  .line 881
    move-object/from16 v0, p0
    iget v2, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
    invoke-virtual { v10, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 882
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->hasState([I)Z
    move-result v3
    if-eqz v3, :L19
  .line 883
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  :L19
  .line 887
    const/4 v2, -1
    if-eq v4, v2, :L21
  .line 888
    invoke-virtual { v10, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 889
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->hasState([I)Z
    move-result v3
    if-eqz v3, :L20
  .line 890
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_FOCUSED:[I
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  :L20
  .line 892
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "accessibility"
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v2 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v2
    if-eqz v2, :L21
  .line 893
    move-object/from16 v0, p0
    invoke-direct { v0, v4 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v2
  .line 894
    move-object/from16 v0, p0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->announceForAccessibility(Ljava/lang/CharSequence;)V
  :L21
  .line 898
    move-object/from16 v0, p0
    iput v4, v0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mActiveTarget:I
    goto :L16
  :L22
  .line 874
    const/4 v2, 3
    move-object/from16 v0, p0
    invoke-direct { v0, v2, v5, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
  .line 875
    move-object/from16 v0, p0
    invoke-direct { v0, v5, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateGlowPosition(FF)V
    goto :L18
  :L23
    move v2, v4
    goto/16 :L9
.end method

.method private handleUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 802
    const/4 v0, 5
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
  .line 803
    return-void
.end method

.method private hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .registers 13
  .prologue
    const/4 v7, 0
  .line 411
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->cancel()V
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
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
  .line 414
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "alpha"
    aput-object v6, v4, v5
    const/4 v5, 5
  .line 415
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "x"
    aput-object v6, v4, v5
    const/4 v5, 7
  .line 416
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "y"
    aput-object v6, v4, v5
    const/16 v5, 9
  .line 417
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/16 v5, 10
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/16 v5, 11
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 12
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 13
    aput-object p4, v4, v5
  .line 412
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 421
    return-void
.end method

.method private hideTargets(ZZ)V
  .registers 16
  .prologue
  .line 489
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->cancel()V
  .line 492
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAnimatingTargets:Z
  .line 493
    if-eqz p1, :L4
    const/16 v0, 200
    move v4, v0
  :L0
  .line 494
    if-eqz p1, :L5
    const/16 v0, 200
    move v3, v0
  :L1
  .line 496
    if-eqz p2, :L6
  .line 497
    const/high16 v0, 0x3f800000
    move v1, v0
  :L2
  .line 498
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 499
    sget-object v6, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeOut:Landroid/animation/TimeInterpolator;
  .line 500
    const/4 v0, 0
    move v2, v0
  :L3
    if-ge v2, v5, :L7
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 502
    sget-object v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 503
    iget-object v7, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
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
  .line 505
    invoke-static { v12 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/4 v11, 4
    const-string v12, "scaleX"
    aput-object v12, v10, v11
    const/4 v11, 5
  .line 506
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/4 v11, 6
    const-string v12, "scaleY"
    aput-object v12, v10, v11
    const/4 v11, 7
  .line 507
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v12
    aput-object v12, v10, v11
    const/16 v11, 8
    const-string v12, "delay"
    aput-object v12, v10, v11
    const/16 v11, 9
  .line 508
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v12
    aput-object v12, v10, v11
    const/16 v11, 10
    const-string v12, "onUpdate"
    aput-object v12, v10, v11
    const/16 v11, 11
    iget-object v12, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v12, v10, v11
  .line 503
    invoke-static { v0, v8, v9, v10 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v7, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 500
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L3
  :L4
  .line 493
    const/4 v0, 0
    move v4, v0
    goto :L0
  :L5
  .line 494
    const/4 v0, 0
    move v3, v0
    goto :L1
  :L6
  .line 497
    const v0, 1061997773
    move v1, v0
    goto :L2
  :L7
  .line 512
    if-eqz p2, :L9
  .line 513
    const/high16 v0, 0x3f800000
  :L8
  .line 514
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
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
  .line 516
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v7, v6
    const/4 v6, 4
    const-string v8, "scaleX"
    aput-object v8, v7, v6
    const/4 v6, 5
  .line 517
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v7, v6
    const/4 v6, 6
    const-string v8, "scaleY"
    aput-object v8, v7, v6
    const/4 v6, 7
  .line 518
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    aput-object v0, v7, v6
    const/16 v0, 8
    const-string v6, "delay"
    aput-object v6, v7, v0
    const/16 v0, 9
  .line 519
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v7, v0
    const/16 v0, 10
    const-string v3, "onUpdate"
    aput-object v3, v7, v0
    const/16 v0, 11
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v3, v7, v0
    const/16 v0, 12
    const-string v3, "onComplete"
    aput-object v3, v7, v0
    const/16 v0, 13
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v3, v7, v0
  .line 514
    invoke-static { v2, v4, v5, v7 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 523
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 524
    return-void
  :L9
  .line 513
    const/high16 v0, 0x3f000000
    goto :L8
.end method

.method private hideUnselected(I)V
  .registers 5
  .prologue
  .line 481
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 482
    if-eq v1, p1, :L1
  .line 483
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  :L1
  .line 481
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 486
    return-void
.end method

.method private highlightSelected(I)V
  .registers 4
  .prologue
  .line 476
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v1, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_ACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 477
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideUnselected(I)V
  .line 478
    return-void
.end method

.method private internalSetTargetResources(I)V
  .registers 9
  .prologue
  .line 576
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->loadDrawableArray(I)Ljava/util/ArrayList;
    move-result-object v4
  .line 577
    iput-object v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
  .line 578
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetResourceId:I
  .line 580
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v3
  .line 581
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v2
  .line 582
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v5
  .line 583
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v5, :L1
  .line 584
    invoke-virtual { v4, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 585
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v6
    invoke-static { v3, v6 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 586
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 583
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 588
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetWidth:I
    if-ne v0, v3, :L2
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetHeight:I
    if-eq v0, v2, :L4
  :L2
  .line 589
    iput v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetWidth:I
  .line 590
    iput v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetHeight:I
  .line 591
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->requestLayout()V
  :L3
  .line 596
    return-void
  :L4
  .line 593
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateTargetPositions(FF)V
  .line 594
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updatePointCloudPosition(FF)V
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
  .line 1133
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v1
  .line 1134
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->length()I
    move-result v2
  .line 1135
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 1136
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L1
  .line 1137
    invoke-virtual { v1, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v4
  .line 1138
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 1136
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 1140
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 1141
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
  .line 562
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
  .line 563
    invoke-virtual { v3, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v4
  .line 564
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->length()I
    move-result v5
  .line 565
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6, v5 }, Ljava/util/ArrayList;-><init>(I)V
    move v2, v1
  :L0
  .line 566
    if-ge v2, v5, :L3
  .line 567
    invoke-virtual { v4, v2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v0
  .line 568
    new-instance v7, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    if-eqz v0, :L2
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I
  :L1
    invoke-direct { v7, v3, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;-><init>(Landroid/content/res/Resources;I)V
  .line 569
    invoke-virtual { v6, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 566
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L2
    move v0, v1
  .line 568
    goto :L1
  :L3
  .line 571
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->recycle()V
  .line 572
    return-object v6
.end method

.method private replaceTargetDrawables(Landroid/content/res/Resources;II)Z
  .registers 10
  .prologue
    const/4 v0, 0
  .line 1176
    if-eqz p2, :L0
    if-nez p3, :L2
  :L0
    move v1, v0
  :L1
  .line 1195
    return v1
  :L2
  .line 1181
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
  .line 1182
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v4
    move v2, v0
    move v1, v0
  :L3
  .line 1183
    if-ge v2, v4, :L5
  .line 1184
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1185
    if-eqz v0, :L6
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v5
    if-ne v5, p2, :L6
  .line 1186
    invoke-virtual { v0, p1, p3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setDrawable(Landroid/content/res/Resources;I)V
  .line 1187
    const/4 v0, 1
  :L4
  .line 1183
    add-int/lit8 v2, v2, 1
    move v1, v0
    goto :L3
  :L5
  .line 1191
    if-eqz v1, :L1
  .line 1192
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->requestLayout()V
    goto :L1
  :L6
    move v0, v1
    goto :L4
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 329
  .line 330
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 331
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 342
    return p2
  :L1
  .line 336
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    goto :L0
  .line 331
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
  .line 927
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGrabbedState:I
    if-eq p1, v0, :L2
  .line 928
    if-eqz p1, :L0
  .line 929
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->vibrate()V
  :L0
  .line 931
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGrabbedState:I
  .line 932
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    if-eqz v0, :L2
  .line 933
    if-nez p1, :L3
  .line 934
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;->onReleased(Landroid/view/View;I)V
  :L1
  .line 938
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L2
  .line 941
    return-void
  :L3
  .line 936
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;->onGrabbed(Landroid/view/View;I)V
    goto :L1
.end method

.method private showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .registers 12
  .prologue
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->cancel()V
  .line 400
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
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
  .line 402
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "alpha"
    aput-object v6, v4, v5
    const/4 v5, 5
  .line 403
    invoke-static { p3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 9
    aput-object p4, v4, v5
  .line 400
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 407
    return-void
.end method

.method private showTargets(Z)V
  .registers 13
  .prologue
  .line 527
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->stop()V
  .line 528
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAnimatingTargets:Z
  .line 529
    if-eqz p1, :L3
    const/16 v0, 50
    move v3, v0
  :L0
  .line 530
    if-eqz p1, :L4
    const/16 v0, 200
    move v1, v0
  :L1
  .line 531
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v4
  .line 532
    const/4 v0, 0
    move v2, v0
  :L2
    if-ge v2, v4, :L5
  .line 533
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 534
    sget-object v5, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 535
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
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
  .line 537
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/4 v9, 4
    const-string v10, "scaleX"
    aput-object v10, v8, v9
    const/4 v9, 5
    const/high16 v10, 0x3f800000
  .line 538
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/4 v9, 6
    const-string v10, "scaleY"
    aput-object v10, v8, v9
    const/4 v9, 7
    const/high16 v10, 0x3f800000
  .line 539
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v10
    aput-object v10, v8, v9
    const/16 v9, 8
    const-string v10, "delay"
    aput-object v10, v8, v9
    const/16 v9, 9
  .line 540
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v10
    aput-object v10, v8, v9
    const/16 v9, 10
    const-string v10, "onUpdate"
    aput-object v10, v8, v9
    const/16 v9, 11
    iget-object v10, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v10, v8, v9
  .line 535
    invoke-static { v0, v6, v7, v8 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    invoke-virtual { v5, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 532
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L2
  :L3
  .line 529
    const/4 v0, 0
    move v3, v0
    goto :L0
  :L4
  .line 530
    const/4 v0, 0
    move v1, v0
    goto :L1
  :L5
  .line 543
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    int-to-long v4, v1
    const/16 v1, 14
    new-array v1, v1, [Ljava/lang/Object;
    const/4 v6, 0
    const-string v7, "ease"
    aput-object v7, v1, v6
    const/4 v6, 1
    sget-object v7, Lcom/techno/technoui/themes/common/glowpad/Ease$Cubic;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v7, v1, v6
    const/4 v6, 2
    const-string v7, "alpha"
    aput-object v7, v1, v6
    const/4 v6, 3
    const/high16 v7, 0x3f800000
  .line 545
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v7
    aput-object v7, v1, v6
    const/4 v6, 4
    const-string v7, "scaleX"
    aput-object v7, v1, v6
    const/4 v6, 5
    const/high16 v7, 0x3f800000
  .line 546
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v7
    aput-object v7, v1, v6
    const/4 v6, 6
    const-string v7, "scaleY"
    aput-object v7, v1, v6
    const/4 v6, 7
    const/high16 v7, 0x3f800000
  .line 547
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v7
    aput-object v7, v1, v6
    const/16 v6, 8
    const-string v7, "delay"
    aput-object v7, v1, v6
    const/16 v6, 9
  .line 548
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    aput-object v3, v1, v6
    const/16 v3, 10
    const-string v6, "onUpdate"
    aput-object v6, v1, v3
    const/16 v3, 11
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v1, v3
    const/16 v3, 12
    const-string v6, "onComplete"
    aput-object v6, v1, v3
    const/16 v3, 13
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v6, v1, v3
  .line 543
    invoke-static { v2, v4, v5, v1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 552
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 553
    return-void
.end method

.method private square(F)F
  .registers 3
  .prologue
  .line 1074
    mul-float v0, p1, p1
    return v0
.end method

.method private startBackgroundAnimation(IF)V
  .registers 9
  .prologue
  .line 735
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 736
    iget-boolean v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAlwaysTrackFinger:Z
    if-eqz v1, :L1
    if-eqz v0, :L1
  .line 737
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    if-eqz v1, :L0
  .line 738
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 740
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
  .line 742
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v1, v4
    const/4 v4, 4
    const-string v5, "delay"
    aput-object v5, v1, v4
    const/4 v4, 5
    const/16 v5, 50
  .line 743
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v1, v4
  .line 740
    invoke-static { v0, v2, v3, v1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 744
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mBackgroundAnimator:Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  :L1
  .line 746
    return-void
.end method

.method private startWaveAnimation()V
  .registers 10
  .prologue
    const/4 v8, 0
    const/high16 v7, 0x40000000
  .line 700
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->cancel()V
  .line 701
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 702
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v7
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setRadius(F)V
  .line 703
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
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
  .line 705
    invoke-static { v8 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 4
    const-string v6, "radius"
    aput-object v6, v4, v5
    const/4 v5, 5
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    mul-float/2addr v6, v7
  .line 706
    invoke-static { v6 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/16 v5, 8
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/16 v5, 9
    new-instance v6, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$5;
    invoke-direct { v6, p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$5;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
    aput-object v6, v4, v5
  .line 703
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->add(Ljava/lang/Object;)Z
  .line 715
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 716
    return-void
.end method

.method private stopAndHideWaveAnimation()V
  .registers 3
  .prologue
  .line 695
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->cancel()V
  .line 696
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 697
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
  .line 356
    packed-switch p1, :L7
  :L0
  .line 395
    return-void
  :L1
  .line 358
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->deactivateTargets()V
  .line 359
    invoke-direct { p0, v1, v1, v2, v4 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 360
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->startBackgroundAnimation(IF)V
  .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    sget-object v1, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->STATE_INACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setState([I)V
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
    goto :L0
  :L2
  .line 366
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->startBackgroundAnimation(IF)V
    goto :L0
  :L3
  .line 370
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 371
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->deactivateTargets()V
  .line 372
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->showTargets(Z)V
  .line 373
    const/16 v0, 200
    invoke-direct { p0, v0, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->startBackgroundAnimation(IF)V
  .line 374
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setGrabbedState(I)V
  .line 375
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 376
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->announceTargets()V
    goto :L0
  :L4
  .line 381
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 382
    invoke-direct { p0, v1, v1, v3, v4 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
    goto :L0
  :L5
  .line 387
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setAlpha(F)V
  .line 388
    invoke-direct { p0, v1, v1, v2, v4 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->showGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
    goto :L0
  :L6
  .line 392
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->doFinish()V
    goto :L0
  .line 356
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
  .line 944
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
    sub-float v1, p1, v1
  .line 945
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
    sub-float v2, p2, v2
  .line 946
    iget-boolean v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAlwaysTrackFinger:Z
    if-nez v3, :L0
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->dist2(FF)F
    move-result v3
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getScaledGlowRadiusSquared()F
    move-result v4
    cmpg-float v3, v3, v4
    if-gtz v3, :L2
  :L0
  .line 948
    const/4 v3, 2
    invoke-direct { p0, v3, p1, p2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->switchToState(IFF)V
  .line 949
    invoke-direct { p0, v1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateGlowPosition(FF)V
  .line 950
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDragging:Z
  :L1
  .line 953
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private updateGlowPosition(FF)V
  .registers 4
  .prologue
  .line 785
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setX(F)V
  .line 786
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->glowManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->setY(F)V
  .line 787
    return-void
.end method

.method private updatePointCloudPosition(FF)V
  .registers 4
  .prologue
  .line 1052
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->setCenter(FF)V
  .line 1053
    return-void
.end method

.method private updateTargetPositions(FF)V
  .registers 13
  .prologue
  .line 1038
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
  .line 1039
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v3
  .line 1040
    const-wide v0, -4604611780675359464L
    int-to-double v4, v3
    div-double/2addr v0, v4
    double-to-float v4, v0
  .line 1041
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v3, :L1
  .line 1042
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1043
    int-to-float v5, v1
    mul-float/2addr v5, v4
  .line 1044
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1045
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1046
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    float-to-double v8, v5
    invoke-static { v8, v9 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v8
    double-to-float v7, v8
    mul-float/2addr v6, v7
    invoke-virtual { v0, v6 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setX(F)V
  .line 1047
    iget v6, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    float-to-double v8, v5
    invoke-static { v8, v9 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v8
    double-to-float v5, v8
    mul-float/2addr v5, v6
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setY(F)V
  .line 1041
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 1049
    return-void
.end method

.method private vibrate()V
  .registers 5
  .prologue
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrator:Landroid/os/Vibrator;
    if-eqz v0, :L0
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrator:Landroid/os/Vibrator;
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrationDuration:I
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/os/Vibrator;->vibrate(J)V
  :L0
  .line 559
    return-void
.end method

.method public getDirectionDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 655
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptionsResourceId:I
    return v0
.end method

.method public getResourceIdForTarget(I)I
  .registers 3
  .prologue
  .line 1145
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1146
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    return v0
  :L1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v0
    goto :L0
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 4
  .prologue
  .line 324
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    mul-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetHeight:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 4
  .prologue
  .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    mul-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetWidth:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method public getTargetDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 634
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptionsResourceId:I
    return v0
.end method

.method public getTargetPosition(I)I
  .registers 4
  .prologue
  .line 1165
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L3
  .line 1166
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1167
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v0
    if-ne v0, p1, :L2
  :L1
  .line 1171
    return v1
  :L2
  .line 1165
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 1171
    const/4 v1, -1
    goto :L1
.end method

.method public getTargetResourceId()I
  .registers 2
  .prologue
  .line 613
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetResourceId:I
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 5
  .prologue
  .line 1057
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mPointCloud:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->draw(Landroid/graphics/Canvas;)V
  .line 1058
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 1059
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 1060
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L2
  .line 1061
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1062
    if-eqz v0, :L1
  .line 1063
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  :L1
  .line 1060
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 1066
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 1067
    return-void
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 903
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 904
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 905
    packed-switch v0, :L5
  :L0
  .line 916
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 917
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 919
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
  :L2
  .line 907
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 910
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 913
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 905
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
    const/4 v7, 0
    const/high16 v6, 0x40000000
  .line 1001
    invoke-super/range { p0 .. p5 }, Landroid/view/View;->onLayout(ZIIII)V
  .line 1002
    sub-int v0, p4, p2
  .line 1003
    sub-int v1, p5, p3
  .line 1007
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getWidth()I
    move-result v2
    int-to-float v2, v2
    iget v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    mul-float/2addr v3, v6
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  .line 1008
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getHeight()I
    move-result v3
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRadius:F
    mul-float/2addr v4, v6
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v3
  .line 1009
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHorizontalInset:I
    int-to-float v4, v4
    int-to-float v0, v0
    iget v5, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetWidth:I
    int-to-float v5, v5
    add-float/2addr v2, v5
  .line 1010
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    div-float/2addr v0, v6
    add-float/2addr v0, v4
  .line 1011
    iget v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVerticalInset:I
    int-to-float v2, v2
    int-to-float v1, v1
    iget v4, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mMaxTargetHeight:I
    int-to-float v4, v4
    add-float/2addr v3, v4
  .line 1012
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    div-float/2addr v1, v6
    add-float/2addr v1, v2
  .line 1014
    iget-boolean v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInitialLayout:Z
    if-eqz v2, :L0
  .line 1015
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->stopAndHideWaveAnimation()V
  .line 1016
    invoke-direct { p0, v7, v7 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideTargets(ZZ)V
  .line 1017
    iput-boolean v7, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mInitialLayout:Z
  :L0
  .line 1020
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1021
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOuterRing:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1023
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionX(F)V
  .line 1024
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mHandleDrawable:Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
    invoke-virtual { v2, v1 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setPositionY(F)V
  .line 1026
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateTargetPositions(FF)V
  .line 1027
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updatePointCloudPosition(FF)V
  .line 1028
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->updateGlowPosition(FF)V
  .line 1030
    iput v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterX:F
  .line 1031
    iput v1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveCenterY:F
  .line 1034
    return-void
.end method

.method protected onMeasure(II)V
  .registers 7
  .prologue
  .line 347
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getSuggestedMinimumWidth()I
    move-result v0
  .line 348
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getSuggestedMinimumHeight()I
    move-result v1
  .line 349
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->resolveMeasured(II)I
    move-result v2
  .line 350
    invoke-direct { p0, p2, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->resolveMeasured(II)I
    move-result v3
  .line 351
    sub-int v0, v2, v0
    sub-int v1, v3, v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->computeInsets(II)V
  .line 352
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setMeasuredDimension(II)V
  .line 353
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 1
  .line 750
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
  .line 751
    const/4 v0, 0
  .line 752
    packed-switch v2, :L7
  :L0
  .line 780
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->invalidate()V
  .line 781
    if-eqz v0, :L6
  :L1
    return v1
  :L2
  .line 755
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleDown(Landroid/view/MotionEvent;)V
  .line 756
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 758
    goto :L0
  :L3
  .line 762
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 764
    goto :L0
  :L4
  .line 768
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleMove(Landroid/view/MotionEvent;)V
  .line 769
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleUp(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 771
    goto :L0
  :L5
  .line 775
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleMove(Landroid/view/MotionEvent;)V
  .line 776
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->handleCancel(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 777
    goto :L0
  :L6
  .line 781
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    goto :L1
  .line 752
  :L7
  .packed-switch 0
    :L2
    :L4
    :L3
    :L5
  .end packed-switch
.end method

.method public ping()V
  .registers 9
  .prologue
    const/4 v1, 0
  .line 676
    iget v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mFeedbackCount:I
    if-lez v0, :L1
  .line 677
    const/4 v2, 1
  .line 678
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
  .line 681
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->size()I
    move-result v0
    if-lez v0, :L2
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L2
  .line 682
    invoke-virtual { v3, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v4
  .line 683
    const-wide/16 v6, 675
    cmp-long v0, v4, v6
    if-gez v0, :L2
    move v0, v1
  :L0
  .line 688
    if-eqz v0, :L1
  .line 689
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->startWaveAnimation()V
  :L1
  .line 692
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
  .line 1208
    if-nez p3, :L1
  :L0
  .line 1236
    return v0
  :L1
  .line 1211
    if-eqz p1, :L4
  :L2
  .line 1213
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 1215
    const/16 v2, 128
    invoke-virtual { v1, p1, v2 }, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v2
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;
  .line 1217
    if-eqz v2, :L4
  .line 1218
    invoke-virtual { v2, p2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v2
  .line 1219
    if-eqz v2, :L4
  .line 1220
    invoke-virtual { v1, p1 }, Landroid/content/pm/PackageManager;->getResourcesForActivity(Landroid/content/ComponentName;)Landroid/content/res/Resources;
    move-result-object v1
  .line 1221
    invoke-direct { p0, v1, p3, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->replaceTargetDrawables(Landroid/content/res/Resources;II)Z
  :L3
    move-result v0
  :L4
  .line 1232
    if-nez v0, :L0
  .line 1234
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { p0, v1, p3, p3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->replaceTargetDrawables(Landroid/content/res/Resources;II)Z
    goto :L0
  :L5
  .line 1224
    move-exception v1
  .line 1225
    const-string v2, "Gp41"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Failed to swap drawable; "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 1226
    invoke-virtual { p1 }, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " not found"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 1225
    invoke-static { v2, v3, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L4
  :L6
  .line 1227
    move-exception v1
  .line 1228
    const-string v2, "Gp41"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Failed to swap drawable from "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 1229
    invoke-virtual { p1 }, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 1228
    invoke-static { v2, v3, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L4
.end method

.method public reset(Z)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 725
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->stop()V
  .line 726
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->stop()V
  .line 727
    const/4 v0, 0
    invoke-direct { p0, v2, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->startBackgroundAnimation(IF)V
  .line 728
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->stopAndHideWaveAnimation()V
  .line 729
    invoke-direct { p0, p1, v2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideTargets(ZZ)V
  .line 730
    const/high16 v0, 0x3f800000
    const/4 v1, 0
    invoke-direct { p0, v2, v2, v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->hideGlow(IIFLandroid/animation/Animator$AnimatorListener;)V
  .line 731
    invoke-static { }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->reset()V
  .line 732
    return-void
.end method

.method public resumeAnimations()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->setSuspended(Z)V
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->setSuspended(Z)V
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->setSuspended(Z)V
  .line 308
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 309
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->start()V
  .line 311
    return-void
.end method

.method public setDirectionDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 643
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptionsResourceId:I
  .line 644
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 647
    return-void
.end method

.method public setEnableTarget(IZ)V
  .registers 6
  .prologue
  .line 1150
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 1151
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;
  .line 1152
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->getResourceId()I
    move-result v2
    if-ne v2, p1, :L2
  .line 1153
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/common/glowpad/TargetDrawable;->setEnabled(Z)V
  :L1
  .line 1157
    return-void
  :L2
  .line 1150
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
.end method

.method public setOnTriggerListener(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;)V
  .registers 2
  .prologue
  .line 1070
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mOnTriggerListener:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
  .line 1071
    return-void
.end method

.method public setTargetDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 622
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptionsResourceId:I
  .line 623
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 626
    return-void
.end method

.method public setTargetResources(I)V
  .registers 3
  .prologue
  .line 604
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mAnimatingTargets:Z
    if-eqz v0, :L1
  .line 606
    iput p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mNewTargetResources:I
  :L0
  .line 610
    return-void
  :L1
  .line 608
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->internalSetTargetResources(I)V
    goto :L0
.end method

.method public setVibrateEnabled(Z)V
  .registers 4
  .prologue
  .line 664
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 665
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrator:Landroid/os/Vibrator;
  :L0
  .line 669
    return-void
  :L1
  .line 667
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mVibrator:Landroid/os/Vibrator;
    goto :L0
.end method

.method public suspendAnimations()V
  .registers 3
  .prologue
    const/4 v1, 1
  .line 299
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mWaveAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->setSuspended(Z)V
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mTargetAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->setSuspended(Z)V
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->mGlowAnimations:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->setSuspended(Z)V
  .line 302
    return-void
.end method
