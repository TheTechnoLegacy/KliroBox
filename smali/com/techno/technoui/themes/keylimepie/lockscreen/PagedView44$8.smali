.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->zoomIn(Ljava/lang/Runnable;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.field final synthetic val$onCompleteRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 2208
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->val$onCompleteRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 2225
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    const/4 v1, 0
    iput-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
  .line 2226
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 2229
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    const/4 v1, 0
    iput-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
  .line 2230
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->val$onCompleteRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 2231
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->val$onCompleteRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 2233
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 6
  .prologue
  .line 2212
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 2213
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
  .line 2214
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;)V
  .line 2215
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
  :L0
  .line 2222
    return-void
.end method
