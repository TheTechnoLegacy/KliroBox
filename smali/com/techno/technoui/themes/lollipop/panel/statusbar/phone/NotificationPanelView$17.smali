.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NotificationPanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->startHighlightIconAnimation(Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;

.field final synthetic val$icon:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 1747
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;->val$icon:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 9
  .prologue
  .line 1750
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;->val$icon:Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;
    const/high16 v2, 0x3f000000
    const/4 v3, 1
    const-wide/16 v4, 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView$17;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;
  .line 1752
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;->access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationPanelView;)Landroid/view/animation/Interpolator;
    move-result-object v6
    const/4 v7, 0
  .line 1750
    invoke-virtual/range { v1 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/KeyguardAffordanceView;->setImageAlpha(FZJLandroid/view/animation/Interpolator;Ljava/lang/Runnable;)V
  .line 1753
    return-void
.end method
