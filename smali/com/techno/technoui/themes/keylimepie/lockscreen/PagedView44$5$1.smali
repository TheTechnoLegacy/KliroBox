.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;->onAnimationStart(Landroid/animation/Animator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;)V
  .registers 2
  .prologue
  .line 2073
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 2076
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 2077
    return-void
.end method
