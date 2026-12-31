.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimation()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 832
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 835
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .line 836
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mStatusBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;->onHintFinished()V
  .line 837
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/4 v1, 0
    iput-boolean v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mHintAnimationRunning:Z
  .line 838
    return-void
.end method
