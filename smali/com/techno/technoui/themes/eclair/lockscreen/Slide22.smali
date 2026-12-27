.class public Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;
.super Landroid/view/ViewGroup;
.source "Slide22.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;,
    Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
  }
.end annotation

.field final static ACTIVE:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static ANIM_DURATION:I = 250

.field private final static ANIM_TARGET_TIME:I = 500

.field private final static DBG:Z = false

.field private final static HORIZONTAL:I = 0

.field private final static LOG_TAG:Ljava/lang/String; = "Slide22"

.field private final static THRESHOLD:F = 0.6666667F

.field private final static TRACKING_MARGIN:I = 50

.field private final static VERTICAL:I = 1

.field private final static VIBRATE_LONG:J = 40L

.field private final static VIBRATE_SHORT:J = 30L

.field private mAnimating:Z

.field private final mAnimationDoneListener:Landroid/view/animation/Animation$AnimationListener;

.field private mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;

.field private mDensity:F

.field private mGrabbedState:I

.field private mHoldLeftOnTransition:Z

.field private mHoldRightOnTransition:Z

.field private mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;

.field private mOnTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;

.field private mOrientation:I

.field private mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;

.field private mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;

.field private mThreshold:F

.field private mTmpRect:Landroid/graphics/Rect;

.field private mTracking:Z

.field private mTriggered:Z

.field private mVibrator:Landroid/os/Vibrator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 446
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->ACTIVE:Ljava/util/HashMap;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 465
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 466
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 472
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 64
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mHoldLeftOnTransition:Z
  .line 65
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mHoldRightOnTransition:Z
  .line 68
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mGrabbedState:I
  .line 69
    iput-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTriggered:Z
  .line 90
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$1;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimationDoneListener:Landroid/view/animation/Animation$AnimationListener;
  .line 475
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTmpRect:Landroid/graphics/Rect;
  .line 477
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOrientation:I
  .line 479
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 480
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mDensity:F
  .line 483
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    const-string v1, "l22_jog_tab_left_unlock"
  .line 484
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->rid(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    const-string v2, "l22_jog_tab_bar_left_unlock"
  .line 485
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->rid(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    const-string v3, "l22_jog_tab_target_gray"
  .line 486
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->rid(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-direct { v0, p0, v1, v2, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;-><init>(Landroid/view/ViewGroup;III)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 487
    new-instance v0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    const-string v1, "l22_jog_tab_right_sound_off"
  .line 488
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->rid(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    const-string v2, "l22_jog_tab_bar_right_sound_off"
  .line 489
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->rid(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    const-string v3, "l22_jog_tab_target_gray"
  .line 490
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->rid(Landroid/content/Context;Ljava/lang/String;)I
    move-result v3
    invoke-direct { v0, p0, v1, v2, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;-><init>(Landroid/view/ViewGroup;III)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 493
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->onAnimationDone()V
    return-void
.end method

.method static synthetic access$202(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;Z)Z
  .registers 2
  .prologue
  .line 51
    iput-boolean p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimating:Z
    return p1
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)V
  .registers 1
  .prologue
  .line 51
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->resetView()V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)Landroid/view/animation/Animation$AnimationListener;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimationDoneListener:Landroid/view/animation/Animation$AnimationListener;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    return-object v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;)Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .registers 2
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    return-object v0
.end method

.method static app(Landroid/widget/TextView;Z)V
  .registers 6
  .prologue
    const/high16 v3, 0xff000000
    const/4 v2, 0
  .line 454
    const/4 v0, 2
    const/high16 v1, 0x41e00000
    invoke-virtual { p0, v0, v1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 455
    if-eqz p1, :L1
  .line 456
    invoke-virtual { p0, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 457
    const/4 v0, 0
    invoke-virtual { p0, v2, v2, v2, v0 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
  :L0
  .line 462
    return-void
  :L1
  .line 459
    const v0, -8355712
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 460
    const/high16 v0, 0x40a00000
    const/high16 v1, 0x3f800000
    invoke-virtual { p0, v0, v2, v1, v3 }, Landroid/widget/TextView;->setShadowLayer(FFFI)V
    goto :L0
.end method

.method private dispatchTriggerEvent(I)V
  .registers 4
  .prologue
  .line 854
    const-wide/16 v0, 40
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->vibrate(J)V
  .line 855
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOnTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
    if-eqz v0, :L0
  .line 856
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOnTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
    invoke-interface { v0, p0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;->onTrigger(Landroid/view/View;I)V
  :L0
  .line 858
    return-void
.end method

.method private isHorizontal()Z
  .registers 2
  .prologue
  .line 731
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOrientation:I
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private log(Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 874
    const-string v0, "Slide22"
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 875
    return-void
.end method

.method private moveHandle(FF)V
  .registers 7
  .prologue
  .line 750
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v0
  .line 751
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$700(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/TextView;
    move-result-object v1
  .line 752
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v2
    if-eqz v2, :L1
  .line 753
    float-to-int v2, p1
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v3
    div-int/lit8 v3, v3, 2
    sub-int/2addr v2, v3
  .line 754
    invoke-virtual { v0, v2 }, Landroid/view/View;->offsetLeftAndRight(I)V
  .line 755
    invoke-virtual { v1, v2 }, Landroid/view/View;->offsetLeftAndRight(I)V
  :L0
  .line 761
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->invalidate()V
  .line 762
    return-void
  :L1
  .line 757
    float-to-int v2, p2
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v3
    div-int/lit8 v3, v3, 2
    sub-int/2addr v2, v3
  .line 758
    invoke-virtual { v0, v2 }, Landroid/view/View;->offsetTopAndBottom(I)V
  .line 759
    invoke-virtual { v1, v2 }, Landroid/view/View;->offsetTopAndBottom(I)V
    goto :L0
.end method

.method private onAnimationDone()V
  .registers 2
  .prologue
  .line 721
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->resetView()V
  .line 722
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimating:Z
  .line 723
    return-void
.end method

.method private resetView()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 735
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->reset(Z)V
  .line 736
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->reset(Z)V
  .line 738
    return-void
.end method

.method static rid(Landroid/content/Context;Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 449
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private setGrabbedState(I)V
  .registers 4
  .prologue
  .line 865
    iget v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mGrabbedState:I
    if-eq p1, v0, :L0
  .line 866
    iput p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mGrabbedState:I
  .line 867
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOnTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
    if-eqz v0, :L0
  .line 868
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOnTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
    iget v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mGrabbedState:I
    invoke-interface { v0, p0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;->onGrabbedStateChange(Landroid/view/View;I)V
  :L0
  .line 871
    return-void
.end method

.method private declared-synchronized vibrate(J)V
  .catchall { :L0 .. :L2 } :L3
  .registers 6
  .prologue
  .line 833
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mVibrator:Landroid/os/Vibrator;
    if-nez v0, :L1
  .line 835
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "vibrator"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mVibrator:Landroid/os/Vibrator;
  :L1
  .line 837
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mVibrator:Landroid/os/Vibrator;
    invoke-virtual { v0, p1, p2 }, Landroid/os/Vibrator;->vibrate(J)V
  :L2
  .line 838
    monitor-exit p0
    return-void
  :L3
  .line 833
    move-exception v0
    monitor-exit p0
    throw v0
.end method

.method private withinView(FFLandroid/view/View;)Z
  .registers 6
  .prologue
    const/high16 v1, 0xc2480000
  .line 726
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L0
    cmpl-float v0, p2, v1
    if-lez v0, :L0
    invoke-virtual { p3 }, Landroid/view/View;->getHeight()I
    move-result v0
    add-int/lit8 v0, v0, 50
    int-to-float v0, v0
    cmpg-float v0, p2, v0
    if-ltz v0, :L1
  :L0
  .line 727
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v0
    if-nez v0, :L3
    cmpl-float v0, p1, v1
    if-lez v0, :L3
    invoke-virtual { p3 }, Landroid/view/View;->getWidth()I
    move-result v0
    add-int/lit8 v0, v0, 50
    int-to-float v0, v0
    cmpg-float v0, p1, v0
    if-gez v0, :L3
  :L1
    const/4 v0, 1
  :L2
  .line 726
    return v0
  :L3
  .line 727
    const/4 v0, 0
    goto :L2
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 12
  .prologue
    const v0, 1059760811
    const v1, 1051372202
    const/4 v2, 0
    const/4 v3, 1
  .line 529
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v4
  .line 530
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v5
  .line 531
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v6
  .line 533
    iget-boolean v7, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimating:Z
    if-eqz v7, :L1
    move v0, v2
  :L0
  .line 572
    return v0
  :L1
  .line 537
    iget-object v7, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-static { v7 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v7
  .line 538
    iget-object v8, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v7, v8 }, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V
  .line 539
    iget-object v7, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTmpRect:Landroid/graphics/Rect;
    float-to-int v8, v5
    float-to-int v9, v6
    invoke-virtual { v7, v8, v9 }, Landroid/graphics/Rect;->contains(II)Z
    move-result v7
  .line 541
    iget-object v8, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-static { v8 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v8
  .line 542
    iget-object v9, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { v8, v9 }, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V
  .line 543
    iget-object v8, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTmpRect:Landroid/graphics/Rect;
    float-to-int v5, v5
    float-to-int v6, v6
    invoke-virtual { v8, v5, v6 }, Landroid/graphics/Rect;->contains(II)Z
    move-result v5
  .line 545
    iget-boolean v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTracking:Z
    if-nez v6, :L2
    if-nez v7, :L2
    if-nez v5, :L2
    move v0, v2
  .line 546
    goto :L0
  :L2
  .line 549
    packed-switch v4, :L11
  :L3
    move v0, v3
  .line 572
    goto :L0
  :L4
  .line 551
    iput-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTracking:Z
  .line 552
    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTriggered:Z
  .line 553
    const-wide/16 v4, 30
    invoke-direct { p0, v4, v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->vibrate(J)V
  .line 554
    if-eqz v7, :L8
  .line 555
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 556
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 557
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v2
    if-eqz v2, :L7
  :L5
    iput v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mThreshold:F
  .line 558
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setGrabbedState(I)V
  :L6
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setState(I)V
  .line 566
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->showTarget()V
  .line 567
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->hide()V
    goto :L3
  :L7
    move v0, v1
  .line 557
    goto :L5
  :L8
  .line 560
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 561
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iput-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 562
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v2
    if-eqz v2, :L10
  :L9
    iput v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mThreshold:F
  .line 563
    const/4 v0, 2
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setGrabbedState(I)V
    goto :L6
  :L10
    move v1, v0
  .line 562
    goto :L9
  .line 549
  :L11
  .packed-switch 0
    :L4
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 12
  .prologue
  .line 742
    if-nez p1, :L1
  :L0
  .line 747
    return-void
  :L1
  .line 745
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v1
    if-eqz v1, :L4
    const/4 v5, 0
  :L2
    move v1, p2
    move v2, p3
    move v3, p4
    move v4, p5
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->layout(IIIII)V
  .line 746
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v1
    if-eqz v1, :L5
    const/4 v5, 1
  :L3
    move v1, p2
    move v2, p3
    move v3, p4
    move v4, p5
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->layout(IIIII)V
    goto :L0
  :L4
  .line 745
    const/4 v5, 3
    goto :L2
  :L5
  .line 746
    const/4 v5, 2
    goto :L3
.end method

.method protected onMeasure(II)V
  .registers 10
  .prologue
  .line 497
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 498
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 500
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v2
  .line 501
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v3
  .line 503
    if-eqz v0, :L0
    if-nez v2, :L1
  :L0
  .line 504
    const-string v4, "Slide22"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Slide22 cannot have UNSPECIFIED MeasureSpec(wspec="
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, ", hspec="
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ")"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v2, Ljava/lang/RuntimeException;
    const-string v5, "Slide22stack:"
    invoke-direct { v2, v5 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    invoke-static { v4, v0, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L1
  .line 509
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->measure()V
  .line 510
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->measure()V
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->getTabWidth()I
    move-result v0
  .line 512
    iget-object v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->getTabWidth()I
    move-result v2
  .line 513
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->getTabHeight()I
    move-result v4
  .line 514
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v5 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->getTabHeight()I
    move-result v5
  .line 517
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v6
    if-eqz v6, :L3
  .line 518
    add-int/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 519
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L2
  .line 524
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setMeasuredDimension(II)V
  .line 525
    return-void
  :L3
  .line 521
    invoke-static { v0, v5 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 522
    add-int v0, v4, v5
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    goto :L2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 9
  .prologue
    const/4 v6, 0
    const/4 v4, 2
    const/4 v2, 1
    const/4 v3, 0
  .line 600
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTracking:Z
    if-eqz v0, :L0
  .line 601
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v5
  .line 602
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 603
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 605
    packed-switch v5, :L23
  :L0
  .line 648
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTracking:Z
    if-nez v0, :L1
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L2
  :L1
    move v3, v2
  :L2
    return v3
  :L3
  .line 607
    invoke-direct { p0, v0, v1, p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->withinView(FFLandroid/view/View;)Z
    move-result v5
    if-eqz v5, :L22
  .line 608
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->moveHandle(FF)V
  .line 609
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v5
    if-eqz v5, :L10
  :L4
  .line 610
    iget v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mThreshold:F
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v1
    if-eqz v1, :L11
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getWidth()I
    move-result v1
  :L5
    int-to-float v1, v1
    mul-float/2addr v1, v5
  .line 612
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v5
    if-eqz v5, :L15
  .line 613
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    if-ne v5, v6, :L13
  .line 614
    cmpl-float v0, v0, v1
    if-lez v0, :L12
    move v0, v2
  :L6
  .line 619
    iget-boolean v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTriggered:Z
    if-nez v1, :L0
    if-eqz v0, :L0
  .line 620
    iput-boolean v2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTriggered:Z
  .line 621
    iput-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTracking:Z
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setState(I)V
  .line 623
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    if-ne v0, v1, :L19
    move v1, v2
  :L7
  .line 624
    if-eqz v1, :L20
    move v0, v2
  :L8
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->dispatchTriggerEvent(I)V
  .line 627
    if-eqz v1, :L21
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mHoldLeftOnTransition:Z
  :L9
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->startAnimating(Z)V
  .line 628
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setGrabbedState(I)V
    goto :L0
  :L10
    move v0, v1
  .line 609
    goto :L4
  :L11
  .line 610
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getHeight()I
    move-result v1
    goto :L5
  :L12
    move v0, v3
  .line 614
    goto :L6
  :L13
    cmpg-float v0, v0, v1
    if-gez v0, :L14
    move v0, v2
    goto :L6
  :L14
    move v0, v3
    goto :L6
  :L15
  .line 616
    iget-object v5, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    if-ne v5, v6, :L17
  .line 617
    cmpg-float v0, v0, v1
    if-gez v0, :L16
    move v0, v2
    goto :L6
  :L16
    move v0, v3
    goto :L6
  :L17
    cmpl-float v0, v0, v1
    if-lez v0, :L18
    move v0, v2
    goto :L6
  :L18
    move v0, v3
    goto :L6
  :L19
    move v1, v3
  .line 623
    goto :L7
  :L20
    move v0, v4
  .line 625
    goto :L8
  :L21
  .line 627
    iget-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mHoldRightOnTransition:Z
    goto :L9
  :L22
  .line 636
    iput-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTracking:Z
  .line 637
    iput-boolean v3, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mTriggered:Z
  .line 638
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->show(Z)V
  .line 639
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->reset(Z)V
  .line 640
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->hideTarget()V
  .line 641
    iput-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 642
    iput-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 643
    invoke-direct { p0, v3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->setGrabbedState(I)V
    goto/16 :L0
  .line 605
  :L23
  .packed-switch 1
    :L22
    :L3
    :L22
  .end packed-switch
.end method

.method public reset(Z)V
  .registers 3
  .prologue
  .line 582
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->reset(Z)V
  .line 583
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->reset(Z)V
  .line 584
    if-nez p1, :L0
  .line 585
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimating:Z
  :L0
  .line 587
    return-void
.end method

.method public setHoldAfterTrigger(ZZ)V
  .registers 3
  .prologue
  .line 825
    iput-boolean p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mHoldLeftOnTransition:Z
  .line 826
    iput-boolean p2, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mHoldRightOnTransition:Z
  .line 827
    return-void
.end method

.method public setLeftHintText(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 789
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L0
  .line 790
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setHintText(Ljava/lang/CharSequence;)V
  :L0
  .line 792
    return-void
.end method

.method public setLeftTabResources(IIII)V
  .registers 6
  .prologue
  .line 776
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setIcon(I)V
  .line 777
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setTarget(I)V
  .line 778
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setBarBackgroundResource(I)V
  .line 779
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setTabBackgroundResource(I)V
  .line 780
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mLeftSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->updateDrawableStates()V
  .line 781
    return-void
.end method

.method public setOnTriggerListener(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;)V
  .registers 2
  .prologue
  .line 846
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOnTriggerListener:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$OnTriggerListener;
  .line 847
    return-void
.end method

.method public setRightHintText(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 819
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L0
  .line 820
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setHintText(Ljava/lang/CharSequence;)V
  :L0
  .line 822
    return-void
.end method

.method public setRightTabResources(IIII)V
  .registers 6
  .prologue
  .line 806
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setIcon(I)V
  .line 807
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setTarget(I)V
  .line 808
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p3 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setBarBackgroundResource(I)V
  .line 809
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0, p4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->setTabBackgroundResource(I)V
  .line 810
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->updateDrawableStates()V
  .line 811
    return-void
.end method

.method public setVisibility(I)V
  .registers 3
  .prologue
  .line 592
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getVisibility()I
    move-result v0
    if-eq p1, v0, :L0
    const/4 v0, 4
    if-ne p1, v0, :L0
  .line 593
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->reset(Z)V
  :L0
  .line 595
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 596
    return-void
.end method

.method startAnimating(Z)V
  .registers 14
  .prologue
    const-wide/16 v10, 250
    const/4 v8, 1
    const/4 v1, 0
    const/4 v7, 0
  .line 652
    iput-boolean v8, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mAnimating:Z
  .line 655
    iget-object v4, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mCurrentSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 656
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mOtherSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
  .line 659
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L4
  .line 660
    invoke-static { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getRight()I
    move-result v2
  .line 661
    invoke-static { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getWidth()I
    move-result v0
  .line 662
    invoke-static { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getLeft()I
    move-result v3
  .line 663
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getWidth()I
    move-result v5
  .line 664
    if-eqz p1, :L0
    move v0, v1
  :L0
  .line 665
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    if-ne v4, v6, :L3
    add-int/2addr v2, v5
    sub-int v0, v2, v0
    neg-int v0, v0
  :L1
    move v2, v1
    move v3, v0
  :L2
  .line 678
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    int-to-float v1, v3
    int-to-float v5, v2
    invoke-direct { v0, v7, v1, v7, v5 }, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V
  .line 679
    invoke-virtual { v0, v10, v11 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 680
    new-instance v1, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 681
    invoke-virtual { v0, v8 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 682
    new-instance v1, Landroid/view/animation/TranslateAnimation;
    int-to-float v5, v3
    int-to-float v6, v2
    invoke-direct { v1, v7, v5, v7, v6 }, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V
  .line 683
    invoke-virtual { v1, v10, v11 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 684
    new-instance v5, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v5 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { v1, v5 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 685
    invoke-virtual { v1, v8 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 687
    new-instance v5, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;
    invoke-direct { v5, p0, p1, v3, v2 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$2;-><init>(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;ZII)V
    invoke-virtual { v0, v5 }, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V
  .line 716
    invoke-virtual { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->hideTarget()V
  .line 717
    invoke-virtual { v4, v0, v1 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->startAnimation(Landroid/view/animation/Animation;Landroid/view/animation/Animation;)V
  .line 718
    return-void
  :L3
  .line 666
    sub-int v2, v5, v3
    add-int/2addr v2, v5
    sub-int v0, v2, v0
    goto :L1
  :L4
  .line 669
    invoke-static { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getTop()I
    move-result v2
  .line 670
    invoke-static { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getBottom()I
    move-result v3
  .line 671
    invoke-static { v4 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;->access$100(Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getHeight()I
    move-result v0
  .line 672
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->getHeight()I
    move-result v5
  .line 673
    if-eqz p1, :L5
    move v0, v1
  :L5
  .line 675
    iget-object v6, p0, Lcom/techno/technoui/themes/eclair/lockscreen/Slide22;->mRightSlider:Lcom/techno/technoui/themes/eclair/lockscreen/Slide22$Slider;
    if-ne v4, v6, :L7
    add-int/2addr v2, v5
    sub-int v0, v2, v0
  :L6
    move v2, v0
    move v3, v1
  .line 676
    goto :L2
  :L7
    sub-int v2, v5, v3
    add-int/2addr v2, v5
    sub-int v0, v2, v0
    neg-int v0, v0
    goto :L6
.end method
