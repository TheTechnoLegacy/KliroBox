.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "StackStateAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->startAlphaAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;JJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field public mWasCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;

.field final synthetic val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.field final synthetic val$newEndValue:F

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;F)V
  .registers 4
  .prologue
  .line 490
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    iput p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$newEndValue:F
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 507
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->mWasCancelled:Z
  .line 508
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    const/4 v1, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setLayerType(ILandroid/graphics/Paint;)V
  .line 496
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$newEndValue:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->mWasCancelled:Z
    if-nez v0, :L0
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setVisibility(I)V
  :L0
  .line 500
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->access$600()I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->access$700()I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 502
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->val$child:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->access$800()I
    move-result v1
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTag(ILjava/lang/Object;)V
  .line 503
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 512
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$5;->mWasCancelled:Z
  .line 513
    return-void
.end method
