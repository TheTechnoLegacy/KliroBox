.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 876
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
  .line 879
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->mKeyguardBottomArea:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/KeyguardBottomAreaView;->getIndicationView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
  .line 880
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 450
  .line 881
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
  .line 882
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$800(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)Landroid/view/animation/Interpolator;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 883
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 884
    return-void
.end method
