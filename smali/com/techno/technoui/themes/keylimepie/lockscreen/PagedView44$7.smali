.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->endReordering()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.field final synthetic val$onCompleteRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 2180
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;->val$onCompleteRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 2182
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$7;->val$onCompleteRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->zoomIn(Ljava/lang/Runnable;)Z
  .line 2183
    return-void
.end method
