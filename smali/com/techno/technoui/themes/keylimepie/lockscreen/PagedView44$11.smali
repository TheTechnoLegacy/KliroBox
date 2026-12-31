.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$11;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onFlingToDelete(Landroid/graphics/PointF;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.field final synthetic val$onAnimationEndRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 2443
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$11;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$11;->val$onAnimationEndRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 2445
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$11;->val$onAnimationEndRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 2446
    return-void
.end method
