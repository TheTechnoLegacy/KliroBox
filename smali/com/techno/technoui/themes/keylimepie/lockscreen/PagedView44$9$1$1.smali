.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;)V
  .registers 2
  .prologue
  .line 2380
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1$1;->this$2:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 2383
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1$1;->this$2:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$802(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Z)Z
  .line 2384
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1$1;->this$2:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onEndReordering()V
  .line 2385
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1$1;->this$2:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;->this$1:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onRemoveViewAnimationCompleted()V
  .line 2386
    return-void
.end method
