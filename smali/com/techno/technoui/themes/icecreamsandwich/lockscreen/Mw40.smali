.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
.super Landroid/view/View;
.source "Mw40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
  }
.end annotation

.field private final static ATTRS:[Ljava/lang/String;

.field private final static CHEVRON_ANIMATION_DURATION:I = 850

.field private final static CHEVRON_INCREMENTAL_DELAY:I = 160

.field private final static DEBUG:Z = false

.field private final static HIDE_ANIMATION_DELAY:I = 200

.field private final static HIDE_ANIMATION_DURATION:I = 1200

.field private final static RETURN_TO_HOME_DELAY:I = 1200

.field private final static RETURN_TO_HOME_DURATION:I = 300

.field private final static SHOW_ANIMATION_DELAY:I = 0

.field private final static SHOW_ANIMATION_DURATION:I = 0

.field private final static SNAP_MARGIN_DEFAULT:F = 20.0F

.field private final static STATE_FINISH:I = 4

.field private final static STATE_FIRST_TOUCH:I = 1

.field private final static STATE_IDLE:I = 0

.field private final static STATE_SNAP:I = 3

.field private final static STATE_TRACKING:I = 2

.field private final static TAG:Ljava/lang/String; = "Mw40"

.field private final static TAP_RADIUS_SCALE_ACCESSIBILITY_ENABLED:F = 1.3F

.field private mActiveTarget:I

.field private mAnimatingTargets:Z

.field private mChevronAnimationInterpolator:Landroid/animation/TimeInterpolator;

.field private mChevronAnimations:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;",
      ">;"
    }
  .end annotation
.end field

.field private mChevronDrawables:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;",
      ">;"
    }
  .end annotation
.end field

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

.field private mGrabbedState:I

.field private mHandleAnimation:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;

.field private mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;

.field private mHitRadius:F

.field private mHorizontalOffset:F

.field private mNewTargetResources:I

.field private mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;

.field private mOuterRadius:F

.field private mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;

.field private mResetListener:Landroid/animation/Animator$AnimatorListener;

.field private mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;

.field private mSnapMargin:F

.field private mTapRadius:F

.field private mTargetAnimations:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;",
      ">;"
    }
  .end annotation
.end field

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
      "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;",
      ">;"
    }
  .end annotation
.end field

.field private mTargetResourceId:I

.field private mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;

.field private mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private mVerticalOffset:F

.field private mVibrationDuration:I

.field private mVibrator:Landroid/os/Vibrator;

.field private mWaveCenterX:F

.field private mWaveCenterY:F

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 144
    const/16 v0, 16
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "targetDrawables"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "targetDescriptions"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "directionDescriptions"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "handleDrawable"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "leftChevronDrawable"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "rightChevronDrawable"
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "topChevronDrawable"
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "bottomChevronDrawable"
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string v2, "waveDrawable"
    aput-object v2, v0, v1
    const/16 v1, 9
    const-string v2, "outerRadius"
    aput-object v2, v0, v1
    const/16 v1, 10
    const-string v2, "hitRadius"
    aput-object v2, v0, v1
    const/16 v1, 11
    const-string v2, "vibrationDuration"
    aput-object v2, v0, v1
    const/16 v1, 12
    const-string v2, "snapMargin"
    aput-object v2, v0, v1
    const/16 v1, 13
    const-string v2, "feedbackCount"
    aput-object v2, v0, v1
    const/16 v1, 14
    const-string v2, "verticalOffset"
    aput-object v2, v0, v1
    const/16 v1, 15
    const-string v2, "horizontalOffset"
    aput-object v2, v0, v1
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 16
  .prologue
    const/4 v12, 2
    const/4 v9, 3
    const/4 v3, 1
    const/4 v2, 0
    const/4 v1, 0
  .line 150
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 80
    sget-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quad;->easeOut:Landroid/animation/TimeInterpolator;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimationInterpolator:Landroid/animation/TimeInterpolator;
  .line 82
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
  .line 83
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronDrawables:Ljava/util/ArrayList;
  .line 84
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimations:Ljava/util/ArrayList;
  .line 85
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
  .line 94
    iput v9, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
  .line 95
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrationDuration:I
  .line 97
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mActiveTarget:I
  .line 103
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
  .line 104
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
  .line 105
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
  .line 109
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$1;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mResetListener:Landroid/animation/Animator$AnimatorListener;
  .line 115
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$2;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
  .line 122
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$3;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .line 130
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$4;-><init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
  .line 151
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
  .line 154
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    array-length v0, v0
    new-array v2, v0, [I
  .line 155
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    array-length v0, v0
    new-array v4, v0, [I
    move v0, v1
  :L0
  .line 156
    sget-object v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    array-length v6, v6
    if-ge v0, v6, :L1
  .line 157
    sget-object v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    aget-object v6, v6, v0
    const-string v7, "attr"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v5, v6, v7, v8 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    aput v6, v2, v0
  .line 158
    aget v6, v2, v0
    aput v6, v4, v0
  .line 156
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 160
    invoke-static { v4 }, Ljava/util/Arrays;->sort([I)V
  .line 161
    invoke-virtual { p1, p2, v4 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v6
  .line 162
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    array-length v0, v0
    new-array v7, v0, [I
    move v0, v1
  :L2
  .line 163
    sget-object v8, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ATTRS:[Ljava/lang/String;
    array-length v8, v8
    if-ge v0, v8, :L3
  .line 164
    aget v8, v2, v0
    invoke-static { v4, v8 }, Ljava/util/Arrays;->binarySearch([II)I
    move-result v8
    aput v8, v7, v0
  .line 163
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 171
    const/16 v0, 9
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
  .line 172
    const/16 v0, 15
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHorizontalOffset:F
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHorizontalOffset:F
  .line 173
    const/16 v0, 14
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVerticalOffset:F
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVerticalOffset:F
  .line 174
    const/16 v0, 10
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
  .line 175
    const/16 v0, 12
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
  .line 176
    const/16 v0, 11
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrationDuration:I
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrationDuration:I
  .line 177
    const/16 v0, 13
    aget v0, v7, v0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
    invoke-virtual { v6, v0, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
  .line 178
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    aget v2, v7, v9
    invoke-virtual { v6, v2, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v2
    invoke-direct { v0, v5, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;-><init>(Landroid/content/res/Resources;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTapRadius:F
  .line 180
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    const/16 v2, 8
    aget v2, v7, v2
    invoke-virtual { v6, v2, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v2
    invoke-direct { v0, v5, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;-><init>(Landroid/content/res/Resources;I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 183
    const/4 v0, 4
    new-array v8, v0, [I
    const/4 v0, 4
    aget v0, v7, v0
    aput v0, v8, v1
    const/4 v0, 5
    aget v0, v7, v0
    aput v0, v8, v3
    const/4 v0, 6
    aget v0, v7, v0
    aput v0, v8, v12
    const/4 v0, 7
    aget v0, v7, v0
    aput v0, v8, v9
  .line 184
    array-length v9, v8
    move v4, v1
  :L4
    if-ge v4, v9, :L9
    aget v0, v8, v4
  .line 185
    invoke-virtual { v6, v0, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v10
    move v0, v1
  :L5
  .line 186
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
    if-ge v0, v2, :L8
  .line 187
    iget-object v11, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronDrawables:Ljava/util/ArrayList;
    if-eqz v10, :L7
    new-instance v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-direct { v2, v5, v10 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;-><init>(Landroid/content/res/Resources;I)V
  :L6
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 186
    add-int/lit8 v0, v0, 1
    goto :L5
  :L7
  .line 187
    const/4 v2, 0
    goto :L6
  :L8
  .line 184
    add-int/lit8 v0, v4, 1
    move v4, v0
    goto :L4
  :L9
  .line 192
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 193
    aget v2, v7, v1
    invoke-virtual { v6, v2, v0 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v2
    if-eqz v2, :L10
  .line 194
    iget v2, v0, Landroid/util/TypedValue;->resourceId:I
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->internalSetTargetResources(I)V
  :L10
  .line 196
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    if-eqz v2, :L11
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-nez v2, :L12
  :L11
  .line 197
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify at least one target drawable"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L12
  .line 201
    aget v2, v7, v3
    invoke-virtual { v6, v2, v0 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v2
    if-eqz v2, :L14
  .line 202
    iget v2, v0, Landroid/util/TypedValue;->resourceId:I
  .line 203
    if-nez v2, :L13
  .line 204
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify target descriptions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L13
  .line 206
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setTargetDescriptionsResourceId(I)V
  :L14
  .line 210
    aget v2, v7, v12
    invoke-virtual { v6, v2, v0 }, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z
    move-result v2
    if-eqz v2, :L16
  .line 211
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I
  .line 212
    if-nez v0, :L15
  .line 213
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Must specify direction descriptions"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L15
  .line 215
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setDirectionDescriptionsResourceId(I)V
  :L16
  .line 218
    invoke-virtual { v6 }, Landroid/content/res/TypedArray;->recycle()V
  .line 219
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrationDuration:I
    if-lez v0, :L17
    move v1, v3
  :L17
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setVibrateEnabled(Z)V
  .line 220
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)F
  .registers 2
  .prologue
  .line 47
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)F
  .registers 2
  .prologue
  .line 47
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;IFF)V
  .registers 4
  .prologue
  .line 47
    invoke-direct { p0, p1, p2, p3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->switchToState(IFF)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .registers 2
  .prologue
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)I
  .registers 2
  .prologue
  .line 47
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mNewTargetResources:I
    return v0
.end method

.method static synthetic access$402(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;I)I
  .registers 2
  .prologue
  .line 47
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mNewTargetResources:I
    return p1
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;I)V
  .registers 2
  .prologue
  .line 47
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->internalSetTargetResources(I)V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;Z)V
  .registers 2
  .prologue
  .line 47
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideTargets(Z)V
    return-void
.end method

.method static synthetic access$702(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;Z)Z
  .registers 2
  .prologue
  .line 47
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mAnimatingTargets:Z
    return p1
.end method

.method private announceTargets()V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 911
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 912
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v3
    move v0, v1
  :L0
  .line 913
    if-ge v0, v3, :L3
  .line 914
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v4
  .line 915
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getDirectionDescription(I)Ljava/lang/String;
    move-result-object v5
  .line 916
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 917
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v6
    if-nez v6, :L1
  .line 918
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    aput-object v4, v6, v1
    invoke-static { v5, v6 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
  .line 919
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 921
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    if-lez v4, :L2
  .line 922
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->announceText(Ljava/lang/String;)V
  :L2
  .line 913
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 925
    return-void
.end method

.method private announceText(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 928
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 929
    const/16 v0, 8
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->sendAccessibilityEvent(I)V
  .line 930
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 931
    return-void
.end method

.method private deactivateTargets()V
  .registers 4
  .prologue
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 364
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
    goto :L0
  :L1
  .line 366
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mActiveTarget:I
  .line 367
    return-void
.end method

.method private dispatchGrabbedEvent(I)V
  .registers 3
  .prologue
  .line 397
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->vibrate()V
  .line 398
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
    if-eqz v0, :L0
  .line 399
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;->onGrabbed(Landroid/view/View;I)V
  :L0
  .line 401
    return-void
.end method

.method private dispatchTriggerEvent(I)V
  .registers 3
  .prologue
  .line 390
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->vibrate()V
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
    if-eqz v0, :L0
  .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;->onTrigger(Landroid/view/View;I)V
  :L0
  .line 394
    return-void
.end method

.method private dist2(FF)F
  .registers 5
  .prologue
  .line 897
    mul-float v0, p1, p1
    mul-float v1, p2, p2
    add-float/2addr v0, v1
    return v0
.end method

.method private doFinish()V
  .registers 11
  .prologue
    const/4 v9, 3
    const/4 v8, 2
    const/high16 v4, 0x3f800000
    const/4 v1, 1
    const/4 v2, 0
  .line 404
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mActiveTarget:I
  .line 405
    const/4 v0, -1
    if-eq v5, v0, :L3
    move v0, v1
  :L0
  .line 408
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideTargets(Z)V
  .line 411
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    if-eqz v0, :L4
    const/4 v3, 0
  :L1
    invoke-virtual { v6, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
  .line 412
    if-eqz v0, :L5
  .line 413
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    sget-object v3, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_ACTIVE:[I
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 415
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideUnselected(I)V
  .line 419
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mActiveTarget:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->dispatchTriggerEvent(I)V
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    const-wide/16 v6, 0
    const/16 v3, 14
    new-array v3, v3, [Ljava/lang/Object;
    const-string v5, "ease"
    aput-object v5, v3, v2
    sget-object v5, Lcom/techno/technoui/themes/common/glowpad/Ease$Quart;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v5, v3, v1
    const-string v1, "delay"
    aput-object v1, v3, v8
    const/16 v1, 1200
  .line 422
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    aput-object v1, v3, v9
    const/4 v1, 4
    const-string v5, "alpha"
    aput-object v5, v3, v1
    const/4 v1, 5
  .line 423
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    aput-object v4, v3, v1
    const/4 v1, 6
    const-string v4, "x"
    aput-object v4, v3, v1
    const/4 v1, 7
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
  .line 424
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    aput-object v4, v3, v1
    const/16 v1, 8
    const-string v4, "y"
    aput-object v4, v3, v1
    const/16 v1, 9
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
  .line 425
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    aput-object v4, v3, v1
    const/16 v1, 10
    const-string v4, "onUpdate"
    aput-object v4, v3, v1
    const/16 v1, 11
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v4, v3, v1
    const/16 v1, 12
    const-string v4, "onComplete"
    aput-object v4, v3, v1
    const/16 v1, 13
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mResetListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v4, v3, v1
  .line 420
    invoke-static { v0, v6, v7, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleAnimation:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
  :L2
  .line 440
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setGrabbedState(I)V
  .line 441
    return-void
  :L3
    move v0, v2
  .line 405
    goto/16 :L0
  :L4
    move v3, v4
  .line 411
    goto/16 :L1
  :L5
  .line 430
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    const-wide/16 v6, 300
    const/16 v0, 14
    new-array v5, v0, [Ljava/lang/Object;
    const-string v0, "ease"
    aput-object v0, v5, v2
    sget-object v0, Lcom/techno/technoui/themes/common/glowpad/Ease$Quart;->easeOut:Landroid/animation/TimeInterpolator;
    aput-object v0, v5, v1
    const-string v0, "delay"
    aput-object v0, v5, v8
  .line 432
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    aput-object v0, v5, v9
    const/4 v0, 4
    const-string v1, "alpha"
    aput-object v1, v5, v0
    const/4 v0, 5
  .line 433
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    aput-object v1, v5, v0
    const/4 v0, 6
    const-string v1, "x"
    aput-object v1, v5, v0
    const/4 v0, 7
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
  .line 434
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    aput-object v1, v5, v0
    const/16 v0, 8
    const-string v1, "y"
    aput-object v1, v5, v0
    const/16 v0, 9
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
  .line 435
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    aput-object v1, v5, v0
    const/16 v0, 10
    const-string v1, "onUpdate"
    aput-object v1, v5, v0
    const/16 v0, 11
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v1, v5, v0
    const/16 v0, 12
    const-string v1, "onComplete"
    aput-object v1, v5, v0
    const/16 v1, 13
  .line 437
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDragging:Z
    if-eqz v0, :L7
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mResetListenerWithPing:Landroid/animation/Animator$AnimatorListener;
  :L6
    aput-object v0, v5, v1
  .line 430
    invoke-static { v3, v6, v7, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleAnimation:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    goto :L2
  :L7
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mResetListener:Landroid/animation/Animator$AnimatorListener;
    goto :L6
.end method

.method private dump()V
  .registers 4
  .prologue
  .line 223
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Outer Radius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 224
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "HitRadius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 225
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "SnapMargin = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 226
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "FeedbackCount = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 227
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "VibrationDuration = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrationDuration:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 228
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "TapRadius = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTapRadius:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 229
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterX = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 230
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "WaveCenterY = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 231
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "HorizontalOffset = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHorizontalOffset:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 232
    const-string v0, "Mw40"
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "VerticalOffset = "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVerticalOffset:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 233
    return-void
.end method

.method private getDirectionDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 946
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 947
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
  .line 948
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 949
    const-string v0, "Mw40"
    const-string v1, "The number of target drawables must be euqal to the number of direction descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 951
    const/4 v0, 0
  :L1
  .line 954
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private getScaledTapRadiusSquared()F
  .registers 3
  .prologue
  .line 902
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 903
    const v0, 1067869798
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTapRadius:F
    mul-float/2addr v0, v1
  :L0
  .line 907
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->square(F)F
    move-result v0
    return v0
  :L1
  .line 905
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTapRadius:F
    goto :L0
.end method

.method private getTargetDescription(I)Ljava/lang/String;
  .registers 4
  .prologue
  .line 934
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 935
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptionsResourceId:I
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->loadDescriptions(I)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
  .line 936
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eq v0, v1, :L2
  .line 937
    const-string v0, "Mw40"
    const-string v1, "The number of target drawables must be euqal to the number of target descriptions."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 939
    const/4 v0, 0
  :L1
  .line 942
    return-object v0
  :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    goto :L1
.end method

.method private handleDown(Landroid/view/MotionEvent;)V
  .registers 3
  .prologue
  .line 670
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->trySwitchToFirstTouchState(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L0
  .line 671
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDragging:Z
  .line 672
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopTargetAnimation()V
  .line 673
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ping()V
  :L0
  .line 675
    return-void
.end method

.method private handleMove(Landroid/view/MotionEvent;)V
  .registers 14
  .prologue
  .line 683
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDragging:Z
    if-nez v0, :L1
  .line 684
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->trySwitchToFirstTouchState(Landroid/view/MotionEvent;)Z
  :L0
  .line 755
    return-void
  :L1
  .line 688
    const/4 v4, -1
  .line 689
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getHistorySize()I
    move-result v9
  .line 690
    const/4 v0, 0
    move v8, v0
  :L2
    add-int/lit8 v0, v9, 1
    if-ge v8, v0, :L22
  .line 691
    if-ge v8, v9, :L11
    invoke-virtual { p1, v8 }, Landroid/view/MotionEvent;->getHistoricalX(I)F
    move-result v2
  :L3
  .line 692
    if-ge v8, v9, :L12
    invoke-virtual { p1, v8 }, Landroid/view/MotionEvent;->getHistoricalY(I)F
    move-result v0
  :L4
  .line 693
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    sub-float v3, v2, v1
  .line 694
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    sub-float v5, v0, v1
  .line 695
    invoke-direct { p0, v3, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->dist2(FF)F
    move-result v1
    float-to-double v6, v1
    invoke-static { v6, v7 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v6
    double-to-float v6, v6
  .line 696
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    cmpl-float v1, v6, v1
    if-lez v1, :L13
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    div-float/2addr v1, v6
  :L5
  .line 697
    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    mul-float/2addr v3, v1
    add-float/2addr v3, v7
  .line 698
    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    mul-float/2addr v1, v5
    add-float/2addr v1, v7
  .line 700
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->size()I
    move-result v5
    const/4 v7, 1
    if-ne v5, v7, :L14
    const/4 v5, 1
    move v7, v5
  :L6
  .line 701
    if-eqz v7, :L15
  .line 703
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    iget v10, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
    sub-float/2addr v5, v10
  .line 704
    cmpl-float v5, v6, v5
    if-lez v5, :L7
  .line 705
    const/4 v4, 0
    move v0, v1
    move v2, v3
  :L7
  .line 727
    const/4 v5, -1
    if-eq v4, v5, :L21
  .line 728
    const/4 v5, 3
    invoke-direct { p0, v5, v2, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->switchToState(IFF)V
  .line 729
    if-eqz v7, :L19
  :L8
  .line 730
    if-eqz v7, :L20
  :L9
  .line 731
    const/4 v0, 0
    invoke-direct { p0, v3, v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->moveHandleTo(FFZ)V
  .line 732
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 733
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_FOCUSED:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->hasState([I)Z
    move-result v1
    if-eqz v1, :L10
  .line 734
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_FOCUSED:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 735
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
  :L10
  .line 690
    add-int/lit8 v0, v8, 1
    move v8, v0
    goto :L2
  :L11
  .line 691
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    goto :L3
  :L12
  .line 692
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    goto :L4
  :L13
  .line 696
    const/high16 v1, 0x3f800000
    goto :L5
  :L14
  .line 700
    const/4 v5, 0
    move v7, v5
    goto :L6
  :L15
  .line 711
    const v5, 2139095039
  .line 712
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
    mul-float v10, v0, v2
  .line 713
    const/4 v0, 0
    move v2, v0
    move v6, v4
  :L16
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v2, v0, :L18
  .line 715
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 716
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getX()F
    move-result v4
    sub-float v4, v3, v4
  .line 717
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getY()F
    move-result v11
    sub-float v11, v1, v11
  .line 718
    mul-float/2addr v4, v4
    mul-float/2addr v11, v11
    add-float/2addr v4, v11
  .line 719
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->isEnabled()Z
    move-result v0
    if-eqz v0, :L24
    cmpg-float v0, v4, v10
    if-gez v0, :L24
    cmpg-float v0, v4, v5
    if-gez v0, :L24
    move v6, v2
  :L17
  .line 713
    add-int/lit8 v0, v2, 1
    move v2, v0
    move v5, v4
    goto :L16
  :L18
    move v0, v1
    move v2, v3
    move v4, v6
  .line 725
    goto :L7
  :L19
  .line 729
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getX()F
    move-result v3
    goto/16 :L8
  :L20
  .line 730
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getY()F
    move-result v1
    goto/16 :L9
  :L21
  .line 738
    const/4 v1, 2
    invoke-direct { p0, v1, v2, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->switchToState(IFF)V
  .line 739
    const/4 v1, 0
    invoke-direct { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->moveHandleTo(FFZ)V
  .line 740
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
    goto/16 :L10
  :L22
  .line 745
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->invalidateGlobalRegion(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;)V
  .line 747
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mActiveTarget:I
    if-eq v0, v4, :L23
    const/4 v0, -1
    if-eq v4, v0, :L23
  .line 748
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->dispatchGrabbedEvent(I)V
  .line 749
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L23
  .line 750
    invoke-direct { p0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getTargetDescription(I)Ljava/lang/String;
    move-result-object v0
  .line 751
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->announceText(Ljava/lang/String;)V
  :L23
  .line 754
    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mActiveTarget:I
    goto/16 :L0
  :L24
    move v4, v5
    goto :L17
.end method

.method private handleUp(Landroid/view/MotionEvent;)V
  .registers 5
  .prologue
  .line 679
    const/4 v0, 4
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-direct { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->switchToState(IFF)V
  .line 680
    return-void
.end method

.method private hideChevrons()V
  .registers 4
  .prologue
  .line 865
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 866
    if-eqz v0, :L0
  .line 867
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
    goto :L0
  :L1
  .line 870
    return-void
.end method

.method private hideTargets(Z)V
  .registers 16
  .prologue
    const/4 v13, 3
    const/4 v12, 2
    const/4 v11, 1
    const/4 v2, 0
    const/4 v10, 0
  .line 453
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 454
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopTargetAnimation()V
  :L0
  .line 458
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mAnimatingTargets:Z
  .line 459
    if-eqz p1, :L6
  .line 460
    if-eqz p1, :L3
    const/16 v0, 1200
    move v1, v0
  :L1
  .line 461
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 462
    sget-object v4, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 463
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    int-to-long v6, v1
    const/4 v5, 6
    new-array v5, v5, [Ljava/lang/Object;
    const-string v8, "alpha"
    aput-object v8, v5, v2
  .line 464
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    aput-object v8, v5, v11
    const-string v8, "delay"
    aput-object v8, v5, v12
    const/16 v8, 200
  .line 465
    invoke-static { v8 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v8
    aput-object v8, v5, v13
    const/4 v8, 4
    const-string v9, "onUpdate"
    aput-object v9, v5, v8
    const/4 v8, 5
    iget-object v9, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v9, v5, v8
  .line 463
    invoke-static { v0, v6, v7, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v0
    invoke-virtual { v4, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
    move v1, v2
  .line 460
    goto :L1
  :L4
  .line 468
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    int-to-long v4, v1
    const/16 v1, 8
    new-array v1, v1, [Ljava/lang/Object;
    const-string v6, "alpha"
    aput-object v6, v1, v2
  .line 469
    invoke-static { v10 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    aput-object v2, v1, v11
    const-string v2, "delay"
    aput-object v2, v1, v12
    const/16 v2, 200
  .line 470
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    aput-object v2, v1, v13
    const/4 v2, 4
    const-string v6, "onUpdate"
    aput-object v6, v1, v2
    const/4 v2, 5
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v1, v2
    const/4 v2, 6
    const-string v6, "onComplete"
    aput-object v6, v1, v2
    const/4 v2, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v6, v1, v2
  .line 468
    invoke-static { v3, v4, v5, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L5
  .line 480
    return-void
  :L6
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L7
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 475
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 476
    invoke-virtual { v0, v10 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
    goto :L7
  :L8
  .line 478
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, v10 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
    goto :L5
.end method

.method private hideUnselected(I)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 444
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L2
  .line 445
    if-eq v1, p1, :L1
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
  :L1
  .line 444
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 449
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
  .line 450
    return-void
.end method

.method private internalSetTargetResources(I)V
  .registers 10
  .prologue
    const/4 v1, 0
  .line 523
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v2
  .line 524
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->length()I
    move-result v3
  .line 525
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4, v3 }, Ljava/util/ArrayList;-><init>(I)V
  .line 526
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    move v0, v1
  :L0
  .line 527
    if-ge v0, v3, :L1
  .line 528
    new-instance v6, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v2, v0, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v7
    invoke-direct { v6, v5, v7 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;-><init>(Landroid/content/res/Resources;I)V
    invoke-virtual { v4, v6 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 527
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 530
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 531
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetResourceId:I
  .line 532
    iput-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
  .line 533
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->updateTargetPositions()V
  .line 534
    return-void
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
  .line 958
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;
    move-result-object v1
  .line 959
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->length()I
    move-result v2
  .line 960
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 961
    const/4 v0, 0
  :L0
    if-ge v0, v2, :L1
  .line 962
    invoke-virtual { v1, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v4
  .line 963
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 961
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 965
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 966
    return-object v3
.end method

.method private moveHandleTo(FFZ)V
  .registers 5
  .prologue
  .line 665
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setX(F)V
  .line 666
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setY(F)V
  .line 667
    return-void
.end method

.method private performInitialLayout(FF)V
  .registers 9
  .prologue
    const/4 v5, 0
    const/4 v4, 0
  .line 810
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    cmpl-float v0, v0, v4
    if-nez v0, :L0
  .line 811
    const/high16 v0, 0x3f000000
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->dist2(FF)F
    move-result v1
    float-to-double v2, v1
    invoke-static { v2, v3 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v2
    double-to-float v1, v2
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
  :L0
  .line 813
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
    cmpl-float v0, v0, v4
    if-nez v0, :L1
  .line 815
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v1, 0x40000000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHitRadius:F
  :L1
  .line 817
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
    cmpl-float v0, v0, v4
    if-nez v0, :L2
  .line 818
    const/4 v0, 1
    const/high16 v1, 0x41a00000
  .line 819
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 818
    invoke-static { v0, v1, v2 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mSnapMargin:F
  :L2
  .line 821
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideChevrons()V
  .line 822
    invoke-direct { p0, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideTargets(Z)V
  .line 823
    invoke-direct { p0, p1, p2, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->moveHandleTo(FFZ)V
  .line 824
    return-void
.end method

.method private resolveMeasured(II)I
  .registers 5
  .prologue
  .line 251
  .line 252
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 253
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    sparse-switch v1, :L2
    move p2, v0
  :L0
  .line 264
    return p2
  :L1
  .line 258
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    goto :L0
  .line 253
  :L2
  .sparse-switch
    -2147483648 -> :L1
    0 -> :L0
  .end sparse-switch
.end method

.method private setGrabbedState(I)V
  .registers 4
  .prologue
  .line 783
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mGrabbedState:I
    if-eq p1, v0, :L1
  .line 784
    if-eqz p1, :L0
  .line 785
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->vibrate()V
  :L0
  .line 787
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mGrabbedState:I
  .line 788
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
    if-eqz v0, :L1
  .line 789
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mGrabbedState:I
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L1
  .line 792
    return-void
.end method

.method private showTargets(Z)V
  .registers 15
  .prologue
    const/4 v12, 3
    const/4 v11, 2
    const/4 v10, 1
    const/4 v9, 0
    const/high16 v8, 0x3f800000
  .line 483
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 484
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopTargetAnimation()V
  :L0
  .line 486
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mAnimatingTargets:Z
  .line 487
    if-eqz p1, :L4
  .line 488
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 489
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 490
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    const-wide/16 v4, 0
    const/4 v3, 6
    new-array v3, v3, [Ljava/lang/Object;
    const-string v6, "alpha"
    aput-object v6, v3, v9
  .line 491
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v6
    aput-object v6, v3, v10
    const-string v6, "delay"
    aput-object v6, v3, v11
  .line 492
    invoke-static { v9 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v3, v12
    const/4 v6, 4
    const-string v7, "onUpdate"
    aput-object v7, v3, v6
    const/4 v6, 5
    iget-object v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v7, v3, v6
  .line 490
    invoke-static { v0, v4, v5, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    const-wide/16 v2, 0
    const/16 v4, 8
    new-array v4, v4, [Ljava/lang/Object;
    const-string v5, "alpha"
    aput-object v5, v4, v9
  .line 496
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v5
    aput-object v5, v4, v10
    const-string v5, "delay"
    aput-object v5, v4, v11
  .line 497
    invoke-static { v9 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v4, v12
    const/4 v5, 4
    const-string v6, "onUpdate"
    aput-object v6, v4, v5
    const/4 v5, 5
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v6, v4, v5
    const/4 v5, 6
    const-string v6, "onComplete"
    aput-object v6, v4, v5
    const/4 v5, 7
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetUpdateListener:Landroid/animation/Animator$AnimatorListener;
    aput-object v6, v4, v5
  .line 495
    invoke-static { v1, v2, v3, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L3
  .line 507
    return-void
  :L4
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 502
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 503
    invoke-virtual { v0, v8 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
    goto :L5
  :L6
  .line 505
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, v8 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setAlpha(F)V
    goto :L3
.end method

.method private square(F)F
  .registers 3
  .prologue
  .line 893
    mul-float v0, p1, p1
    return v0
.end method

.method private startChevronAnimation()V
  .registers 15
  .prologue
  .line 312
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const v1, 1053609165
    mul-float/2addr v0, v1
  .line 313
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    const v2, 1063675494
    mul-float/2addr v1, v2
  .line 314
    const/4 v2, 4
    new-array v3, v2, [[F
    const/4 v2, 0
    const/4 v4, 2
    new-array v4, v4, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    sub-float/2addr v6, v0
    aput v6, v4, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    aput v6, v4, v5
    aput-object v4, v3, v2
    const/4 v2, 1
    const/4 v4, 2
    new-array v4, v4, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    add-float/2addr v6, v0
    aput v6, v4, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    aput v6, v4, v5
    aput-object v4, v3, v2
    const/4 v2, 2
    const/4 v4, 2
    new-array v4, v4, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    aput v6, v4, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    sub-float/2addr v6, v0
    aput v6, v4, v5
    aput-object v4, v3, v2
    const/4 v2, 3
    const/4 v4, 2
    new-array v4, v4, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    aput v6, v4, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    add-float/2addr v0, v6
    aput v0, v4, v5
    aput-object v4, v3, v2
  .line 319
    const/4 v0, 4
    new-array v4, v0, [[F
    const/4 v0, 0
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    sub-float/2addr v6, v1
    aput v6, v2, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    aput v6, v2, v5
    aput-object v2, v4, v0
    const/4 v0, 1
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    add-float/2addr v6, v1
    aput v6, v2, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    aput v6, v2, v5
    aput-object v2, v4, v0
    const/4 v0, 2
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    aput v6, v2, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    sub-float/2addr v6, v1
    aput v6, v2, v5
    aput-object v2, v4, v0
    const/4 v0, 3
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v5, 0
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    aput v6, v2, v5
    const/4 v5, 1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    add-float/2addr v1, v6
    aput v1, v2, v5
    aput-object v2, v4, v0
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 328
    const/4 v0, 0
    move v2, v0
  :L0
    const/4 v0, 4
    if-ge v2, v0, :L5
  .line 329
    const/4 v0, 0
    move v1, v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
    if-ge v1, v0, :L4
  .line 330
    mul-int/lit16 v5, v1, 160
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronDrawables:Ljava/util/ArrayList;
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mFeedbackCount:I
    mul-int/2addr v6, v2
    add-int/2addr v6, v1
    invoke-virtual { v0, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 332
    if-nez v0, :L3
  :L2
  .line 329
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L3
  .line 335
    iget-object v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimations:Ljava/util/ArrayList;
    const-wide/16 v8, 850
    const/16 v7, 16
    new-array v7, v7, [Ljava/lang/Object;
    const/4 v10, 0
    const-string v11, "ease"
    aput-object v11, v7, v10
    const/4 v10, 1
    iget-object v11, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimationInterpolator:Landroid/animation/TimeInterpolator;
    aput-object v11, v7, v10
    const/4 v10, 2
    const-string v11, "delay"
    aput-object v11, v7, v10
    const/4 v10, 3
  .line 337
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v7, v10
    const/4 v5, 4
    const-string v10, "x"
    aput-object v10, v7, v5
    const/4 v5, 5
    const/4 v10, 2
    new-array v10, v10, [F
    const/4 v11, 0
    aget-object v12, v3, v2
    const/4 v13, 0
    aget v12, v12, v13
    aput v12, v10, v11
    const/4 v11, 1
    aget-object v12, v4, v2
    const/4 v13, 0
    aget v12, v12, v13
    aput v12, v10, v11
    aput-object v10, v7, v5
    const/4 v5, 6
    const-string v10, "y"
    aput-object v10, v7, v5
    const/4 v5, 7
    const/4 v10, 2
    new-array v10, v10, [F
    const/4 v11, 0
    aget-object v12, v3, v2
    const/4 v13, 1
    aget v12, v12, v13
    aput v12, v10, v11
    const/4 v11, 1
    aget-object v12, v4, v2
    const/4 v13, 1
    aget v12, v12, v13
    aput v12, v10, v11
    aput-object v10, v7, v5
    const/16 v5, 8
    const-string v10, "alpha"
    aput-object v10, v7, v5
    const/16 v5, 9
    const/4 v10, 2
    new-array v10, v10, [F
    fill-array-data v10, :L6
    aput-object v10, v7, v5
    const/16 v5, 10
    const-string v10, "scaleX"
    aput-object v10, v7, v5
    const/16 v5, 11
    const/4 v10, 2
    new-array v10, v10, [F
    fill-array-data v10, :L7
    aput-object v10, v7, v5
    const/16 v5, 12
    const-string v10, "scaleY"
    aput-object v10, v7, v5
    const/16 v5, 13
    const/4 v10, 2
    new-array v10, v10, [F
    fill-array-data v10, :L8
    aput-object v10, v7, v5
    const/16 v5, 14
    const-string v10, "onUpdate"
    aput-object v10, v7, v5
    const/16 v5, 15
    iget-object v10, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    aput-object v10, v7, v5
  .line 335
    invoke-static { v0, v8, v9, v7 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    move-result-object v0
    invoke-virtual { v6, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto/16 :L2
  :L4
  .line 328
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto/16 :L0
  :L5
  .line 346
    return-void
  .line 337
  :L6
  .array-data 4
    0x3f800000
    0x0
  .end array-data
  :L7
  .array-data 4
    0x3f000000
    0x40000000
  .end array-data
  :L8
  .array-data 4
    0x3f000000
    0x40000000
  .end array-data
.end method

.method private stopChevronAnimation()V
  .registers 3
  .prologue
  .line 349
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
  .line 350
    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->end()V
    goto :L0
  :L1
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 353
    return-void
.end method

.method private stopHandleAnimation()V
  .registers 2
  .prologue
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleAnimation:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    if-eqz v0, :L0
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleAnimation:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->end()V
  .line 358
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleAnimation:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
  :L0
  .line 360
    return-void
.end method

.method private stopTargetAnimation()V
  .registers 3
  .prologue
  .line 510
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;
  .line 511
    iget-object v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->end()V
    goto :L0
  :L1
  .line 513
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetAnimations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 514
    return-void
.end method

.method private switchToState(IFF)V
  .registers 7
  .prologue
    const/4 v2, 1
  .line 277
    packed-switch p1, :L4
  :L0
  .line 304
    return-void
  :L1
  .line 279
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->deactivateTargets()V
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
    goto :L0
  :L2
  .line 284
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopHandleAnimation()V
  .line 285
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->deactivateTargets()V
  .line 286
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->showTargets(Z)V
  .line 287
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_ACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 288
    invoke-direct { p0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setGrabbedState(I)V
  .line 289
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 290
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->announceTargets()V
    goto :L0
  :L3
  .line 301
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->doFinish()V
    goto :L0
  .line 277
  :L4
  .packed-switch 0
    :L1
    :L2
    :L0
    :L0
    :L3
  .end packed-switch
.end method

.method private trySwitchToFirstTouchState(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  .line 795
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
  .line 796
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
  .line 797
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    sub-float v4, v2, v4
  .line 798
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    sub-float v5, v3, v5
  .line 799
    invoke-direct { p0, v4, v5 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->dist2(FF)F
    move-result v4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getScaledTapRadiusSquared()F
    move-result v5
    cmpg-float v4, v4, v5
    if-gtz v4, :L1
  .line 801
    invoke-direct { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->switchToState(IFF)V
  .line 802
    invoke-direct { p0, v2, v3, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->moveHandleTo(FFZ)V
  .line 803
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDragging:Z
  :L0
  .line 806
    return v0
  :L1
    move v0, v1
    goto :L0
.end method

.method private updateTargetPositions()V
  .registers 9
  .prologue
  .line 854
    const/4 v0, 0
    move v1, v0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v1, v0, :L1
  .line 855
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 856
    const-wide v2, -4604611780675359464L
    int-to-double v4, v1
    mul-double/2addr v2, v4
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    int-to-double v4, v4
    div-double/2addr v2, v4
  .line 857
    iget v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v6
    double-to-float v6, v6
    mul-float/2addr v5, v6
    add-float/2addr v4, v5
  .line 858
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRadius:F
    invoke-static { v2, v3 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v2
    double-to-float v2, v2
    mul-float/2addr v2, v6
    add-float/2addr v2, v5
  .line 859
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setX(F)V
  .line 860
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setY(F)V
  .line 854
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 862
    return-void
.end method

.method private vibrate()V
  .registers 5
  .prologue
  .line 517
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrator:Landroid/os/Vibrator;
    if-eqz v0, :L0
  .line 518
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrator:Landroid/os/Vibrator;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrationDuration:I
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/os/Vibrator;->vibrate(J)V
  :L0
  .line 520
    return-void
.end method

.method public getDirectionDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 588
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptionsResourceId:I
    return v0
.end method

.method protected getSuggestedMinimumHeight()I
  .registers 4
  .prologue
    const/4 v0, 0
  .line 245
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getHeight()I
    move-result v1
  .line 246
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-lez v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 2
  :L0
    add-int/2addr v0, v1
  .line 245
    return v0
.end method

.method protected getSuggestedMinimumWidth()I
  .registers 4
  .prologue
    const/4 v0, 0
  .line 238
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v1
  .line 239
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-lez v2, :L0
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  :L0
    add-int/2addr v0, v1
  .line 238
    return v0
.end method

.method public getTargetDescriptionsResourceId()I
  .registers 2
  .prologue
  .line 567
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptionsResourceId:I
    return v0
.end method

.method public getTargetResourceId()I
  .registers 2
  .prologue
  .line 546
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetResourceId:I
    return v0
.end method

.method invalidateGlobalRegion(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;)V
  .registers 10
  .prologue
    const/4 v5, 0
  .line 370
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v0
  .line 371
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getHeight()I
    move-result v1
  .line 372
    new-instance v2, Landroid/graphics/RectF;
    int-to-float v3, v0
    int-to-float v4, v1
    invoke-direct { v2, v5, v5, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 373
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getX()F
    move-result v3
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    sub-float v0, v3, v0
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getY()F
    move-result v3
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    sub-float v1, v3, v1
    invoke-virtual { v2, v0, v1 }, Landroid/graphics/RectF;->offset(FF)V
  :L0
  .line 375
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/view/View;
    if-eqz v0, :L1
  .line 376
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 377
    invoke-virtual { v0 }, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;
    move-result-object v1
    invoke-virtual { v1, v2 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 378
    iget v1, v2, Landroid/graphics/RectF;->left:F
    float-to-double v4, v1
    invoke-static { v4, v5 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v4
    double-to-int v1, v4
    iget v3, v2, Landroid/graphics/RectF;->top:F
    float-to-double v4, v3
  .line 379
    invoke-static { v4, v5 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v4
    double-to-int v3, v4
    iget v4, v2, Landroid/graphics/RectF;->right:F
    float-to-double v4, v4
  .line 380
    invoke-static { v4, v5 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v4
    double-to-int v4, v4
    iget v5, v2, Landroid/graphics/RectF;->bottom:F
    float-to-double v6, v5
  .line 381
    invoke-static { v6, v7 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v6
    double-to-int v5, v6
  .line 378
    invoke-virtual { v0, v1, v3, v4, v5 }, Landroid/view/View;->invalidate(IIII)V
    move-object p0, v0
    goto :L0
  :L1
  .line 383
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 4
  .prologue
  .line 874
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getAlpha()F
    move-result v0
    const v1, 994352038
    cmpl-float v0, v0, v1
    if-lez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 875
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 876
    if-eqz v0, :L1
  .line 877
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->draw(Landroid/graphics/Canvas;)V
    goto :L1
  :L2
  .line 880
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mChevronDrawables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
  .line 881
    if-eqz v0, :L3
  .line 882
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->draw(Landroid/graphics/Canvas;)V
    goto :L3
  :L4
  .line 885
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->draw(Landroid/graphics/Canvas;)V
  .line 886
    return-void
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 759
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "accessibility"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 760
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 761
    packed-switch v0, :L5
  :L0
  .line 772
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 773
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->setAction(I)V
  :L1
  .line 775
    invoke-super { p0, p1 }, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
  :L2
  .line 763
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L3
  .line 766
    const/4 v1, 2
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  :L4
  .line 769
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->setAction(I)V
    goto :L0
  .line 761
  :L5
  .packed-switch 7
    :L3
    :L0
    :L2
    :L4
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 11
  .prologue
    const/4 v4, 0
  .line 828
    invoke-super/range { p0 .. p5 }, Landroid/view/View;->onLayout(ZIIII)V
  .line 829
    sub-int v0, p4, p2
  .line 830
    sub-int v1, p5, p3
  .line 831
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHorizontalOffset:F
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v3
    invoke-static { v0, v3 }, Ljava/lang/Math;->max(II)I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    add-float/2addr v0, v2
  .line 832
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVerticalOffset:F
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getHeight()I
    move-result v3
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(II)I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    add-float/2addr v1, v2
  .line 833
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    cmpl-float v2, v0, v2
    if-nez v2, :L0
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    cmpl-float v2, v1, v2
    if-eqz v2, :L3
  :L0
  .line 834
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    cmpl-float v2, v2, v4
    if-nez v2, :L1
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    cmpl-float v2, v2, v4
    if-nez v2, :L1
  .line 835
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->performInitialLayout(FF)V
  :L1
  .line 837
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
  .line 838
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
  .line 840
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setX(F)V
  .line 841
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOuterRing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setY(F)V
  .line 842
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDragging:Z
    if-nez v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getAlpha()F
    move-result v0
    cmpl-float v0, v0, v4
    if-lez v0, :L2
  .line 843
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setX(F)V
  .line 844
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setY(F)V
  :L2
  .line 847
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->updateTargetPositions()V
  :L3
  .line 850
    return-void
.end method

.method protected onMeasure(II)V
  .registers 5
  .prologue
  .line 269
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getSuggestedMinimumWidth()I
    move-result v0
  .line 270
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getSuggestedMinimumHeight()I
    move-result v1
  .line 271
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->resolveMeasured(II)I
    move-result v0
  .line 272
    invoke-direct { p0, p2, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->resolveMeasured(II)I
    move-result v1
  .line 273
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setMeasuredDimension(II)V
  .line 274
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
    const/4 v1, 1
  .line 634
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v2
  .line 636
    const/4 v0, 0
  .line 637
    packed-switch v2, :L7
  :L0
  .line 659
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->invalidate()V
  .line 660
    if-eqz v0, :L6
  :L1
    return v1
  :L2
  .line 639
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->handleDown(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 641
    goto :L0
  :L3
  .line 644
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 646
    goto :L0
  :L4
  .line 649
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->handleMove(Landroid/view/MotionEvent;)V
  .line 650
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->handleUp(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 652
    goto :L0
  :L5
  .line 655
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->handleMove(Landroid/view/MotionEvent;)V
    move v0, v1
  .line 656
    goto :L0
  :L6
  .line 660
    invoke-super { p0, p1 }, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    goto :L1
  .line 637
  :L7
  .packed-switch 0
    :L2
    :L4
    :L3
    :L5
  .end packed-switch
.end method

.method public ping()V
  .registers 1
  .prologue
  .line 610
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopChevronAnimation()V
  .line 611
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->startChevronAnimation()V
  .line 612
    return-void
.end method

.method public reset(Z)V
  .registers 4
  .prologue
  .line 621
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopChevronAnimation()V
  .line 622
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopHandleAnimation()V
  .line 623
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->stopTargetAnimation()V
  .line 624
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideChevrons()V
  .line 625
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->hideTargets(Z)V
  .line 626
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterX:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setX(F)V
  .line 627
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mWaveCenterY:F
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setY(F)V
  .line 628
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mHandleDrawable:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 629
    invoke-static { }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Tweener40;->reset()V
  .line 630
    return-void
.end method

.method public setDirectionDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 576
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptionsResourceId:I
  .line 577
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mDirectionDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 580
    return-void
.end method

.method public setOnTriggerListener(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;)V
  .registers 2
  .prologue
  .line 889
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mOnTriggerListener:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
  .line 890
    return-void
.end method

.method public setTargetDescriptionsResourceId(I)V
  .registers 3
  .prologue
  .line 555
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptionsResourceId:I
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mTargetDescriptions:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
  .line 559
    return-void
.end method

.method public setTargetResources(I)V
  .registers 3
  .prologue
  .line 537
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mAnimatingTargets:Z
    if-eqz v0, :L1
  .line 539
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mNewTargetResources:I
  :L0
  .line 543
    return-void
  :L1
  .line 541
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->internalSetTargetResources(I)V
    goto :L0
.end method

.method public setVibrateEnabled(Z)V
  .registers 4
  .prologue
  .line 597
    if-eqz p1, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 598
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrator:Landroid/os/Vibrator;
  :L0
  .line 602
    return-void
  :L1
  .line 600
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->mVibrator:Landroid/os/Vibrator;
    goto :L0
.end method
