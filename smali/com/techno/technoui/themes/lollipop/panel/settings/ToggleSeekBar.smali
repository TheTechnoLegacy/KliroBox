.class public Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSeekBar;
.super Landroid/widget/SeekBar;
.source "ToggleSeekBar.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 26
    invoke-direct { p0, p1 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V
  .line 27
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 30
    invoke-direct { p0, p1, p2 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .prologue
  .line 34
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 35
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 39
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSeekBar;->isEnabled()Z
    move-result v0
    if-nez v0, :L0
  .line 40
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSeekBar;->setEnabled(Z)V
  :L0
  .line 43
    invoke-super { p0, p1 }, Landroid/widget/SeekBar;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
