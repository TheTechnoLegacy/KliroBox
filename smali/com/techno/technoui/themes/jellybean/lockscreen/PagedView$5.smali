.class public Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->zoomOut()Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)V
  .registers 2
  .prologue
  .line 2065
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 6
  .prologue
  .line 2069
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 2070
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 2071
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
  .line 2072
    invoke-static { v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->access$600(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;)V
  .line 2073
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
  :L0
  .line 2080
    return-void
.end method
