.class public abstract Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
.source "StackScrollerDecorView.java"

.field private mAnimating:Z

.field protected mContent:Landroid/view/View;

.field private mIsVisible:Z

.field private mWillBeGone:Z

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 38
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 39
    return-void
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;Z)Z
  .registers 2
  .prologue
  .line 30
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mAnimating:Z
    return p1
.end method

.method private animateText(ZLjava/lang/Runnable;)V
  .registers 7
  .prologue
  .line 79
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mIsVisible:Z
    if-eq p1, v0, :L5
  .line 81
    if-eqz p1, :L3
    const/high16 v0, 0x3f800000
    move v1, v0
  :L0
  .line 83
    if-eqz p1, :L4
  .line 84
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_IN:Landroid/view/animation/Interpolator;
  :L1
  .line 88
    const/4 v2, 1
    iput-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mAnimating:Z
  .line 89
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mContent:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v2
  .line 90
    invoke-virtual { v2, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 91
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 260
  .line 92
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;
    invoke-direct { v1, p0, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;Ljava/lang/Runnable;)V
  .line 93
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 102
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mIsVisible:Z
  :L2
  .line 108
    return-void
  :L3
  .line 81
    const/4 v0, 0
    move v1, v0
    goto :L0
  :L4
  .line 86
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->ALPHA_OUT:Landroid/view/animation/Interpolator;
    goto :L1
  :L5
  .line 104
    if-eqz p2, :L2
  .line 105
    invoke-interface { p2 }, Ljava/lang/Runnable;->run()V
    goto :L2
.end method

.method public cancelAnimation()V
  .registers 2
  .prologue
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mContent:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 135
    return-void
.end method

.method protected abstract findContentView()Landroid/view/View;
.end method

.method public hasOverlappingRendering()Z
  .registers 2
  .prologue
  .line 130
    const/4 v0, 0
    return v0
.end method

.method public isTransparent()Z
  .registers 2
  .prologue
  .line 56
    const/4 v0, 1
    return v0
.end method

.method public isVisible()Z
  .registers 2
  .prologue
  .line 68
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mIsVisible:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mAnimating:Z
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 43
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->onFinishInflate()V
  .line 44
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->findContentView()Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mContent:Landroid/view/View;
  .line 45
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->setInvisible()V
  .line 46
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 7
  .prologue
  .line 50
    invoke-super/range { p0 .. p5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->onLayout(ZIIII)V
  .line 51
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 52
    return-void
.end method

.method public performAddAnimation(JJ)V
  .registers 6
  .prologue
  .line 125
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->performVisibilityAnimation(Z)V
  .line 126
    return-void
.end method

.method public performRemoveAnimation(JFLjava/lang/Runnable;)V
  .registers 6
  .prologue
  .line 119
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->performVisibilityAnimation(Z)V
  .line 120
    return-void
.end method

.method public performVisibilityAnimation(Z)V
  .registers 3
  .prologue
  .line 60
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->animateText(ZLjava/lang/Runnable;)V
  .line 61
    return-void
.end method

.method public performVisibilityAnimation(ZLjava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 64
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->animateText(ZLjava/lang/Runnable;)V
  .line 65
    return-void
.end method

.method public setInvisible()V
  .registers 3
  .prologue
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mContent:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 112
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mIsVisible:Z
  .line 113
    return-void
.end method

.method public setWillBeGone(Z)V
  .registers 2
  .prologue
  .line 142
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mWillBeGone:Z
  .line 143
    return-void
.end method

.method public willBeGone()Z
  .registers 2
  .prologue
  .line 138
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->mWillBeGone:Z
    return v0
.end method
