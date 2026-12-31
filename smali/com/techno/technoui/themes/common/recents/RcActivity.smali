.class public Lcom/techno/technoui/themes/common/recents/RcActivity;
.super Landroid/app/Activity;
.source "RcActivity.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 7
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method public onBackPressed()V
  .registers 1
  .prologue
  .line 17
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
  .line 18
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 4
  .prologue
  .line 10
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 11
    const/high16 v0, 0x10a0000
    const v1, 17432577
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcActivity;->overridePendingTransition(II)V
  .line 12
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->attach(Landroid/app/Activity;)V
  .line 13
    return-void
.end method

.method protected onDestroy()V
  .registers 1
  .prologue
  .line 30
    invoke-super { p0 }, Landroid/app/Activity;->onDestroy()V
  .line 31
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/recents/RcPanel;->gone(Landroid/app/Activity;)V
  .line 32
    return-void
.end method

.method protected onStop()V
  .registers 2
  .prologue
  .line 22
    invoke-super { p0 }, Landroid/app/Activity;->onStop()V
  .line 23
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/recents/RcActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :L0
  .line 24
    invoke-static { }, Lcom/techno/technoui/themes/common/recents/RcPanel;->hide()V
  :L0
  .line 26
    return-void
.end method
