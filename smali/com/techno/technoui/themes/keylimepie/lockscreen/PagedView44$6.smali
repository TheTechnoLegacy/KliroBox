.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$6;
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

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)V
  .registers 2
  .prologue
  .line 2173
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 2176
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onEndReordering()V
  .line 2177
    return-void
.end method
