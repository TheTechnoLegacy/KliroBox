.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$11;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 934
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$11;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 937
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$11;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->collapse(Z)V
  .line 938
    return-void
.end method
