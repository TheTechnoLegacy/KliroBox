.class final Lcom/techno/technoui/themes/eclair/statusbar/TickerView;
.super Landroid/widget/TextSwitcher;
.source "TickerView.java"

.field ticker:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 11
    invoke-direct { p0, p1 }, Landroid/widget/TextSwitcher;-><init>(Landroid/content/Context;)V
  .line 12
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 6
  .prologue
  .line 16
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/TextSwitcher;->onSizeChanged(IIII)V
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->ticker:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    if-eqz v0, :L0
  .line 18
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/TickerView;->ticker:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->reflowText()V
  :L0
  .line 20
    return-void
.end method
