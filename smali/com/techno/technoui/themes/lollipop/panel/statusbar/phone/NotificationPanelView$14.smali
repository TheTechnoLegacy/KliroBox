.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$14;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->flingSettings(FZLjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
  .registers 2
  .prologue
  .line 1265
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$14;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 1268
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$14;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;F)V
  .line 1269
    return-void
.end method
