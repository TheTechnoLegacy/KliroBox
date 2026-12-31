.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLayoutChangeListener;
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
  .line 924
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
  .registers 15
  .prologue
    const/4 v4, 0
  .line 928
    sub-int v0, p9, p7
  .line 929
    sub-int v1, p5, p3
  .line 930
    if-eq v1, v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    if-eqz v0, :L0
  .line 931
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->getValues()[Landroid/animation/PropertyValuesHolder;
    move-result-object v0
  .line 932
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getCollapsedHeight()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)I
    move-result v3
    add-int/2addr v2, v3
    sub-int/2addr v2, v1
    sub-int/2addr v2, p3
    int-to-float v2, v2
  .line 933
    neg-int v1, v1
    sub-int/2addr v1, p3
    int-to-float v1, v1
  .line 934
    aget-object v0, v0, v4
    const/4 v3, 2
    new-array v3, v3, [F
    aput v1, v3, v4
    const/4 v1, 1
    aput v2, v3, v1
    invoke-virtual { v0, v3 }, Landroid/animation/PropertyValuesHolder;->setFloatValues([F)V
  .line 935
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$9;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ObjectAnimator;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->getCurrentPlayTime()J
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setCurrentPlayTime(J)V
  :L0
  .line 937
    return-void
.end method
