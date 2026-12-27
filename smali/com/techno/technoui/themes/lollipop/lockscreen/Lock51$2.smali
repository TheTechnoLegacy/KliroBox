.class public Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;
.super Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;
.source "Lock51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
  .registers 2
  .prologue
  .line 59
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelBar51;-><init>()V
    return-void
.end method

.method public onClosingFinished()V
  .registers 1
  .prologue
  .line 67
    return-void
.end method

.method public onExpandingFinished()V
  .registers 2
  .prologue
  .line 61
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/NotificationPanelView51;->isFullyCollapsed()Z
    move-result v0
    if-eqz v0, :L0
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$200(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)V
  :L0
  .line 64
    return-void
.end method

.method public onTrackingStarted(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 65
    return-void
.end method

.method public onTrackingStopped(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;Z)V
  .registers 3
  .prologue
  .line 66
    return-void
.end method

.method public panelExpansionChanged(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;FZ)V
  .registers 6
  .prologue
  .line 71
    const v0, 1051931444
    mul-float/2addr v0, p2
    const v1, 1045220557
    add-float/2addr v0, v1
  .line 73
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51$2;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;->access$300(Lcom/techno/technoui/themes/lollipop/lockscreen/Lock51;)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 74
    return-void
.end method

.method public startOpeningPanel(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 68
    return-void
.end method
