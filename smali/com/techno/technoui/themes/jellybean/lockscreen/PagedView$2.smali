.class public Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PagedView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;)V
  .registers 2
  .prologue
  .line 1913
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 1916
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/PagedView;->hideScrollingIndicator(Z)V
  .line 1917
    return-void
.end method
