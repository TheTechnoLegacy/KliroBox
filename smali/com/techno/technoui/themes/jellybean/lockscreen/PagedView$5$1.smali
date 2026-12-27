.class public Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->onAnimationStart(Landroid/animation/Animator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;)V
  .registers 2
  .prologue
  .line 2073
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5$1;->this$1:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 2076
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5$1;->this$1:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$5;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->access$500(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 2077
    return-void
.end method
