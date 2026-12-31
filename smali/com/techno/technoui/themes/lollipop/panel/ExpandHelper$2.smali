.class public Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ExpandHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->finishExpanding(ZF)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;

.field final synthetic val$scaledView:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;Landroid/view/View;)V
  .registers 3
  .prologue
  .line 550
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;->val$scaledView:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->access$400(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;->val$scaledView:Landroid/view/View;
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;->setUserLockedChild(Landroid/view/View;Z)V
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->access$500(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/animation/ObjectAnimator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 555
    return-void
.end method
