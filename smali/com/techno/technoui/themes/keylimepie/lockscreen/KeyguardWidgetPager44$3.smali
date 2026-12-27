.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardWidgetPager44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->animateOutlinesAndSidePages(ZI)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;

.field final synthetic val$show:Z

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;Z)V
  .registers 3
  .prologue
  .line 667
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->val$show:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 677
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->val$show:Z
    if-nez v0, :L2
  .line 678
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->disablePageContentLayers()V
  .line 679
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v0
  .line 680
    if-eqz v0, :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mCurrentPage:I
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->getWidgetPageAt(I)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;
    move-result-object v1
    if-ne v0, v1, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iget-object v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mViewStateManager:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;
  .line 681
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardViewStateManager44;->isChallengeOverlapping()Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 682
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetFrame44;->resetSize()V
  :L1
  .line 684
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const/4 v1, -1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->access$102(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;I)I
  .line 685
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->mShowingInitialHints:Z
  :L2
  .line 687
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)V
  .line 688
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 670
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->val$show:Z
    if-eqz v0, :L0
  .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->enablePageContentLayers()V
  :L0
  .line 673
    return-void
.end method
