.class Lcom/techno/technoui/l51/L51Shade$6;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Shade;->setQsExpanded(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;)V
  .registers 2
  .prologue
  .line 446
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$6;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 449
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$6;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/l51/L51Shade;->setQsFraction(F)V
  .line 450
    return-void
.end method
