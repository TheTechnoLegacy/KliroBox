.class public final Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "RcPanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcPanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Touch"
.end annotation

.field downX:F

.field downY:F

.field final it:Lcom/techno/technoui/themes/common/recents/RcItem;

.field longFired:Z

.field final lp:Ljava/lang/Runnable;

.field swiping:Z

.field final thumb:Landroid/view/View;

.field final v:Landroid/view/View;

.method constructor <init>(Landroid/view/View;Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .registers 5
  .prologue
  .line 649
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 640
    new-instance v0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$1;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->lp:Ljava/lang/Runnable;
  .line 650
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
  .line 651
    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
  .line 652
    iput-object p3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
  .line 653
    return-void
.end method

.method dismiss(I)V
  .registers 6
  .prologue
  .line 686
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->remove(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  .line 687
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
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
  .line 688
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$3;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;)V
  .line 689
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
  .line 700
    return-void
.end method

.method menu()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 7
  :L0
  .prologue
  .line 657
    new-instance v0, Landroid/widget/PopupMenu;
    new-instance v1, Landroid/view/ContextThemeWrapper;
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->ui:Landroid/content/Context;
    const v3, 16973931
    invoke-direct { v1, v2, v3 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
    invoke-direct { v0, v1, v2 }, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V
  .line 658
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const-string v5, "Remove from list"
    invoke-interface { v1, v2, v3, v4, v5 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 659
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;
    move-result-object v1
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 1
    const-string v5, "App info"
    invoke-interface { v1, v2, v3, v4, v5 }, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
  .line 660
    new-instance v1, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$2;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch$2;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;)V
    invoke-virtual { v0, v1 }, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
  .line 679
    invoke-virtual { v0 }, Landroid/widget/PopupMenu;->show()V
  :L1
  .line 683
    return-void
  :L2
  .line 680
    move-exception v0
    goto :L1
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 13
  .prologue
    const-wide/16 v8, 150
    const/high16 v7, 0x3f800000
    const/4 v6, 0
    const/4 v5, 0
    const/4 v1, 1
  .line 704
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->ui:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    int-to-float v0, v0
  .line 705
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v2
    packed-switch v2, :L10
  :L0
  .line 752
    return v1
  :L1
  .line 707
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->downX:F
  .line 708
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->downY:F
  .line 709
    iput-boolean v5, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->swiping:Z
  .line 710
    iput-boolean v5, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->longFired:Z
  .line 711
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
  .line 712
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->lp:Ljava/lang/Runnable;
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v3
    int-to-long v4, v3
    invoke-virtual { v0, v2, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L2
  .line 715
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    iget v3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->downX:F
    sub-float/2addr v2, v3
  .line 716
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->downY:F
    sub-float/2addr v3, v4
  .line 717
    iget-boolean v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->swiping:Z
    if-nez v4, :L3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpl-float v0, v4, v0
    if-lez v0, :L3
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    cmpl-float v0, v0, v3
    if-lez v0, :L3
  .line 718
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->swiping:Z
  .line 719
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v0, v3 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 720
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
    invoke-virtual { v0, v5 }, Landroid/view/View;->setPressed(Z)V
  .line 721
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L3
  .line 722
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L3
  .line 725
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->swiping:Z
    if-eqz v0, :L0
  .line 726
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setTranslationX(F)V
  .line 727
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x3f000000
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v3, v4
    invoke-static { v7, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    div-float/2addr v2, v3
    sub-float v2, v7, v2
    invoke-static { v6, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setAlpha(F)V
    goto/16 :L0
  :L4
  .line 732
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v0, v2 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 733
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
    invoke-virtual { v0, v5 }, Landroid/view/View;->setPressed(Z)V
  .line 734
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iget v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->downX:F
    sub-float/2addr v0, v2
  .line 735
    iget-boolean v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->swiping:Z
    if-eqz v2, :L8
  .line 736
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const v3, 1053609165
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v3, v4
    cmpl-float v2, v2, v3
    if-lez v2, :L7
  .line 737
    cmpl-float v0, v0, v6
    if-lez v0, :L6
    move v0, v1
  :L5
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->dismiss(I)V
    goto/16 :L0
  :L6
    const/4 v0, -1
    goto :L5
  :L7
  .line 739
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto/16 :L0
  :L8
  .line 741
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->longFired:Z
    if-nez v0, :L0
  .line 742
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->launch(Lcom/techno/technoui/themes/common/recents/RcItem;)V
    goto/16 :L0
  :L9
  .line 747
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->lp:Ljava/lang/Runnable;
    invoke-virtual { v0, v2 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 748
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->thumb:Landroid/view/View;
    invoke-virtual { v0, v5 }, Landroid/view/View;->setPressed(Z)V
  .line 749
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$Touch;->v:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v7 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    goto/16 :L0
  .line 705
  :L10
  .packed-switch 0
    :L1
    :L4
    :L2
    :L9
  .end packed-switch
.end method
