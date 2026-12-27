.class public Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9;)V
  .registers 2
  .prologue
  .line 2377
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9$1;->this$1:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 2380
    new-instance v0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9$1$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9$1$1;-><init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9$1;)V
  .line 2388
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9$1;->this$1:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9;
    iget-object v1, v1, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$9;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->zoomIn(Ljava/lang/Runnable;)Z
  .line 2389
    return-void
.end method
