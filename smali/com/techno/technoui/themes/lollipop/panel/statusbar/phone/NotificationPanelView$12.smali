.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$12;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
  .registers 2
  .prologue
  .line 994
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$12;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 997
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$12;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$12;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardStatusBarView;->getAlpha()F
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1802(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;F)F
  .line 998
    return-void
.end method
