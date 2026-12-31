.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
.super Landroid/widget/ImageView;
.source "KeyguardAffordanceView.java"

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 12
    invoke-direct { p0, p1, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public setImageAlpha(FZ)V
  .registers 3
  .prologue
  .line 14
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setAlpha(F)V
    return-void
.end method

.method public setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .registers 7
  .prologue
  .line 13
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setAlpha(F)V
    if-eqz p6, :L0
    invoke-virtual { p0, p6 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method

.method public setImageScale(FZJLandroid/view/animation/Interpolator;)V
  .registers 6
  .prologue
  .line 11
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setScaleX(F)V
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setScaleY(F)V
    return-void
.end method
