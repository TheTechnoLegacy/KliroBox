.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$10;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 909
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 912
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->setExpandedHeightInternal(F)V
  .line 913
    return-void
.end method
