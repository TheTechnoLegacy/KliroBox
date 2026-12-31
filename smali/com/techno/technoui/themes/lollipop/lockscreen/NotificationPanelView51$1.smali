.class public Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationPanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->onEdgeClicked(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;)V
  .registers 2
  .prologue
  .line 318
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mHintAnimationRunning:Z
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->onHintFinished()V
  .line 323
    return-void
.end method
