.class public Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PagedView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->endReordering()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)V
  .registers 2
  .prologue
  .line 2173
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$6;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 2176
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$6;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->onEndReordering()V
  .line 2177
    return-void
.end method
