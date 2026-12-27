.class public Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SearchPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->onAnimationStarted()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;)V
  .registers 2
  .prologue
  .line 103
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->mGlowPadViewListener:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$GlowPadTriggerListener;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$GlowPadTriggerListener;->mWaitingForLaunch:Z
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->access$000(Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;)Lcom/techno/technoui/themes/common/assist/AssistBar;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/common/assist/AssistBar;->hideSearchPanel()V
  .line 107
    return-void
.end method
