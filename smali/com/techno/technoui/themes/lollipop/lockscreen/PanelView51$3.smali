.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->fling(FZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.field final synthetic val$clearAllExpandHack:Z

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)V
  .registers 3
  .prologue
  .line 565
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->val$clearAllExpandHack:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 570
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->mCancelled:Z
  .line 571
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 575
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->val$clearAllExpandHack:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->mCancelled:Z
    if-nez v0, :L0
  .line 576
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->getMaxPanelHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedHeightInternal(F)V
  :L0
  .line 578
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$402(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 579
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->mCancelled:Z
    if-nez v0, :L1
  .line 580
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$3;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$500(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  :L1
  .line 582
    return-void
.end method
