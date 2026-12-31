.class public Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
.source "SearchPanelView41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "GlowPadTriggerListener"
.end annotation

.field mWaitingForLaunch:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)V
  .registers 2
  .prologue
  .line 65
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onFinishFinalAnimation()V
  .registers 1
  .prologue
  .line 90
    return-void
.end method

.method public onGrabbed(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 69
    return-void
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 75
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->mWaitingForLaunch:Z
    if-nez v0, :L0
    if-nez p2, :L0
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->access$000(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)Lcom/techno/technoui/themes/common/assist/AssistBar;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/assist/AssistBar;->hideSearchPanel()V
  :L0
  .line 78
    return-void
.end method

.method public onReleased(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 72
    return-void
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 7
  .prologue
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->access$100(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    move-result-object v0
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getResourceIdForTarget(I)I
    move-result v0
  .line 82
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "i41_ic_action_assist_generic"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L0
  .line 83
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->mWaitingForLaunch:Z
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->access$200(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)V
  .line 85
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->access$300(Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;)V
  :L0
  .line 87
    return-void
.end method
