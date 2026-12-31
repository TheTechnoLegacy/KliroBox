.class public Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PagedView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->animateDragViewToOriginalPosition()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)V
  .registers 2
  .prologue
  .line 2043
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 2046
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->access$400(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)V
  .line 2047
    return-void
.end method
