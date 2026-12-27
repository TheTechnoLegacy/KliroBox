.class public Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$10;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "PanelView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->createHeightAnimator(F)Landroid/animation/ValueAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;)V
  .registers 2
  .prologue
  .line 898
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$10;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 901
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51$10;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/PanelView51;->setExpandedHeightInternal(F)V
  .line 902
    return-void
.end method
