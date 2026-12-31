.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->startUnlockHintAnimation()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 821
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 824
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->access$500(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .line 825
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mStatusBar:Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/Bar51;->onHintFinished()V
  .line 826
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$6;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->mHintAnimationRunning:Z
  .line 827
    return-void
.end method
