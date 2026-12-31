.class public final Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "ItemTouch"
.end annotation

.field downX:F

.field downY:F

.field final it:Lcom/techno/technoui/themes/common/recents/RcItem;

.field longFired:Z

.field final lp:Ljava/lang/Runnable;

.field swiping:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;

.field final thumb:Landroid/view/View;

.field final v:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;Landroid/view/View;Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .registers 6
  .prologue
  .line 609
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 596
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;-><init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->lp:Ljava/lang/Runnable;
  .line 610
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
  .line 611
    iput-object p3, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
  .line 612
    iput-object p4, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
  .line 613
    return-void
.end method

.method dismissItem(I)V
  .registers 6
  .prologue
  .line 616
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->remove(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .line 617
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->items:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 618
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    mul-int/2addr v1, p1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/LinearInterpolator;-><init>()V
  .line 619
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$2;-><init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;)V
  .line 620
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 627
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 15
  .prologue
    const-wide/16 v10, 150
    const/high16 v8, 0x3f800000
    const/4 v7, 0
    const/4 v0, 0
    const/4 v1, 1
  .line 631
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v2
    int-to-float v2, v2
  .line 632
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    packed-switch v3, :L11
  :L0
  .line 684
    return v1
  :L1
  .line 634
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->downX:F
  .line 635
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->downY:F
  .line 636
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->swiping:Z
  .line 637
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->longFired:Z
  .line 639
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
  .line 640
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->lp:Ljava/lang/Runnable;
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v3
    int-to-long v4, v3
    invoke-virtual { v0, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L2
  .line 643
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->downX:F
    sub-float/2addr v3, v4
  .line 644
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    iget v5, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->downY:F
    sub-float/2addr v4, v5
  .line 645
    iget-boolean v5, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->swiping:Z
    if-nez v5, :L4
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v5, v5, v2
    if-lez v5, :L4
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    cmpl-float v5, v5, v6
    if-lez v5, :L4
  .line 646
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->swiping:Z
  .line 647
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v2, v4 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 648
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setPressed(Z)V
  .line 649
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L3
  .line 650
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L3
  .line 657
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->swiping:Z
    if-eqz v0, :L0
  .line 658
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setTranslationX(F)V
  .line 659
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x3f000000
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v3, v4
    invoke-static { v8, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    div-float/2addr v2, v3
    sub-float v2, v8, v2
    invoke-static { v7, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setAlpha(F)V
    goto/16 :L0
  :L4
  .line 652
    iget-boolean v5, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->swiping:Z
    if-nez v5, :L3
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpl-float v2, v4, v2
    if-lez v2, :L3
  .line 653
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 654
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setPressed(Z)V
    move v1, v0
  .line 655
    goto/16 :L0
  :L5
  .line 664
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v2, v3 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 665
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setPressed(Z)V
  .line 666
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->downX:F
    sub-float/2addr v0, v2
  .line 667
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->swiping:Z
    if-eqz v2, :L9
  .line 668
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const v3, 1053609165
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v3, v4
    cmpl-float v2, v2, v3
    if-lez v2, :L8
  .line 669
    cmpl-float v0, v0, v7
    if-lez v0, :L7
    move v0, v1
  :L6
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->dismissItem(I)V
    goto/16 :L0
  :L7
    const/4 v0, -1
    goto :L6
  :L8
  .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v10, v11 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto/16 :L0
  :L9
  .line 673
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->longFired:Z
    if-nez v0, :L0
  .line 674
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->launch(Lcom/techno/technoui/themes/common/recents/RcItem;)V
    goto/16 :L0
  :L10
  .line 679
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcStyle;->H:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v2, v3 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 680
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    invoke-virtual { v2, v0 }, Landroid/view/View;->setPressed(Z)V
  .line 681
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v10, v11 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto/16 :L0
  .line 632
  :L11
  .packed-switch 0
    :L1
    :L5
    :L2
    :L10
  .end packed-switch
.end method
