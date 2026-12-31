.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->onAnimationStart(Landroid/animation/Animator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;)V
  .registers 2
  .prologue
  .line 2215
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 2218
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 2219
    return-void
.end method
