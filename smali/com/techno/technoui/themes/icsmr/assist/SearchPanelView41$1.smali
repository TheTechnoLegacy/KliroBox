.class public Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SearchPanelView41.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->onAnimationStarted()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)V
  .registers 2
  .prologue
  .line 95
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$1;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$1;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    iget-object v0, v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->mGlowPadViewListener:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->mWaitingForLaunch:Z
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$1;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->access$000(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)Lcom/techno/technoui/themes/common/assist/AssistBar;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/assist/AssistBar;->hideSearchPanel()V
  .line 99
    return-void
.end method
