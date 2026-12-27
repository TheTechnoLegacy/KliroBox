.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;
.super Ljava/lang/Object;
.source "QSFooter.java"

.field private final view:Landroid/view/View;

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Landroid/content/Context;)V
  .registers 5
  .prologue
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->view:Landroid/view/View;
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->view:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .prologue
  .line 13
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSFooter;->view:Landroid/view/View;
    return-object v0
.end method

.method public hasFooter()Z
  .registers 2
  .prologue
  .line 13
    const/4 v0, 0
    return v0
.end method

.method public onConfigurationChanged()V
  .registers 1
  .prologue
  .line 14
    return-void
.end method

.method public refreshState()V
  .registers 1
  .prologue
  .line 14
    return-void
.end method

.method public setHost(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;)V
  .registers 2
  .prologue
  .line 14
    return-void
.end method

.method public setListening(Z)V
  .registers 2
  .prologue
  .line 14
    return-void
.end method
