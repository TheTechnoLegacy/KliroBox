.class Lcom/techno/technoui/l51/L51Card$4;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "L51Card.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Card;->setExpanded(ZZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Card;

.method constructor <init>(Lcom/techno/technoui/l51/L51Card;)V
  .registers 2
  .prologue
  .line 559
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Card$4;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 562
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card$4;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    iput v0, v1, Lcom/techno/technoui/l51/L51Card;->curH:F
  .line 563
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card$4;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Card;->requestLayout()V
  .line 564
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card$4;->this$0:Lcom/techno/technoui/l51/L51Card;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card$4;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/l51/L51Card$Host;->onHeightChanged(Lcom/techno/technoui/l51/L51Card;)V
  .line 565
    return-void
.end method
