.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
.source "SpeedBumpView.java"

.field private final mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;

.field private mIsVisible:Z

.field private mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;

.field private final mSpeedBumpHeight:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
  .line 36
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 32
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mIsVisible:Z
  .line 37
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->speed_bump_height:I
  .line 38
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mSpeedBumpHeight:I
  .line 39
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 17563661
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 41
    return-void
.end method

.method public animateDivider(ZJLjava/lang/Runnable;)V
  .registers 7
  .prologue
  .line 92
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mIsVisible:Z
    if-eq p1, v0, :L3
  .line 94
    if-eqz p1, :L2
    const/high16 v0, 0x3f800000
  :L0
  .line 95
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 96
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 97
    invoke-virtual { v1, p2, p3 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 98
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 99
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mFastOutSlowInInterpolator:Landroid/view/animation/Interpolator;
  .line 100
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 101
    invoke-virtual { v0, p4 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 102
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mIsVisible:Z
  :L1
  .line 108
    return-void
  :L2
  .line 94
    const/4 v0, 0
    goto :L0
  :L3
  .line 104
    if-eqz p4, :L1
  .line 105
    invoke-interface { p4 }, Ljava/lang/Runnable;->run()V
    goto :L1
.end method

.method protected getInitialHeight()I
  .registers 2
  .prologue
  .line 51
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mSpeedBumpHeight:I
    return v0
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .prologue
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mSpeedBumpHeight:I
    return v0
.end method

.method public isTransparent()Z
  .registers 2
  .prologue
  .line 76
    const/4 v0, 1
    return v0
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 45
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->onFinishInflate()V
  .line 46
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->speedbump_line:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
  .line 47
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 8
  .prologue
  .line 61
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->onLayout(ZIIII)V
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->getWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->setPivotX(F)V
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->setPivotY(F)V
  .line 64
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 65
    return-void
.end method

.method protected onMeasure(II)V
  .registers 5
  .prologue
  .line 69
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->measureChildren(II)V
  .line 70
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mSpeedBumpHeight:I
  .line 71
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->setMeasuredDimension(II)V
  .line 72
    return-void
.end method

.method public performAddAnimation(JJ)V
  .registers 6
  .prologue
  .line 127
    const/4 v0, 1
    invoke-virtual { p0, v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->performVisibilityAnimation(ZJ)V
  .line 128
    return-void
.end method

.method public performRemoveAnimation(JFLjava/lang/Runnable;)V
  .registers 9
  .prologue
  .line 121
    const/4 v0, 0
    const-wide/16 v2, 0
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->performVisibilityAnimation(ZJ)V
  .line 122
    return-void
.end method

.method public performVisibilityAnimation(ZJ)V
  .registers 6
  .prologue
  .line 80
    const/4 v0, 0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->animateDivider(ZJLjava/lang/Runnable;)V
  .line 81
    return-void
.end method

.method public setInvisible()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->setAlpha(F)V
  .line 112
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->setScaleX(F)V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mLine:Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/AlphaOptimizedView;->setScaleY(F)V
  .line 114
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->mIsVisible:Z
  .line 115
    return-void
.end method
