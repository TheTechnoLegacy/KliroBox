.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;
.super Landroid/widget/FrameLayout;
.source "PanelBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
  }
.end annotation

.field public final static DEBUG:Z

.field public listener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;

.field public mBar:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PhoneStatusBar;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 15
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public onClosingFinished()V
  .registers 2
  .prologue
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->listener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->listener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;->closed()V
  :L0
    return-void
.end method

.method public onExpandingFinished()V
  .registers 1
  .prologue
  .line 16
    return-void
.end method

.method public onTrackingStarted(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 16
    return-void
.end method

.method public onTrackingStopped(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)V
  .registers 3
  .prologue
  .line 16
    return-void
.end method

.method public panelExpansionChanged(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;FZ)V
  .registers 5
  .prologue
  .line 19
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->listener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar;->listener:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;
    invoke-interface { v0, p2, p3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelBar$Listener;->expansion(FZ)V
  :L0
    return-void
.end method

.method public startOpeningPanel(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 17
    return-void
.end method
