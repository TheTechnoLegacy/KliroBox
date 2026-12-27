.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->startQsSizeChangeAnimation(II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)V
  .registers 2
  .prologue
  .line 340
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 5
  .prologue
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Z)V
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->requestPanelHeightUpdate()V
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/animation/ValueAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 346
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getExpandedHeight()I
    move-result v2
    sub-int/2addr v0, v2
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->setHeightOverride(I)V
  .line 347
    return-void
.end method
