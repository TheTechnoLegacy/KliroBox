.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardWidgetPager.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->animateOutlinesAndSidePages(ZI)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;

.field final synthetic val$show:Z

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;Z)V
  .registers 3
  .prologue
  .line 667
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->val$show:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 677
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->val$show:Z
    if-nez v0, :L2
  .line 678
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->disablePageContentLayers()V
  .line 679
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v0
  .line 680
    if-eqz v0, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->mCurrentPage:I
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->getWidgetPageAt(I)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;
    move-result-object v1
    if-ne v0, v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    iget-object v1, v1, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->mViewStateManager:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;
  .line 681
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardViewStateManager;->isChallengeOverlapping()Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 682
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetFrame;->resetSize()V
  :L1
  .line 684
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const/4 v1, -1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->access$102(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;I)I
  .line 685
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->mShowingInitialHints:Z
  :L2
  .line 687
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;)V
  .line 688
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 670
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->val$show:Z
    if-eqz v0, :L0
  .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager$3;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardWidgetPager;->enablePageContentLayers()V
  :L0
  .line 673
    return-void
.end method
