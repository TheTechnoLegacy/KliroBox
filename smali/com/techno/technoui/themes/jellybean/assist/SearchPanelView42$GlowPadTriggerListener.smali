.class public Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42$OnTriggerListener;
.source "SearchPanelView42.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "GlowPadTriggerListener"
.end annotation

.field mWaitingForLaunch:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
  .registers 2
  .prologue
  .line 72
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onFinishFinalAnimation()V
  .registers 1
  .prologue
  .line 97
    return-void
.end method

.method public onGrabbed(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 76
    return-void
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 82
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->mWaitingForLaunch:Z
    if-nez v0, :L0
    if-nez p2, :L0
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->access$000(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)Lcom/techno/technoui/themes/common/assist/AssistBar;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/assist/AssistBar;->hideSearchPanel()V
  :L0
  .line 85
    return-void
.end method

.method public onReleased(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 79
    return-void
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 7
  .prologue
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->access$100(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    move-result-object v0
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;->getResourceIdForTarget(I)I
    move-result v0
  .line 89
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "drawable"
    const-string v3, "i42_ic_action_assist_generic"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L0
  .line 90
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->mWaitingForLaunch:Z
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->access$200(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;->this$0:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->access$300(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
  :L0
  .line 94
    return-void
.end method
