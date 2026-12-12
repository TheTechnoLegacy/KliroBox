.class Lcom/techno/technoui/l51/L51Card$5;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "L51Card.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Card;->dismiss(FJZJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Card;

.method constructor <init>(Lcom/techno/technoui/l51/L51Card;)V
  .registers 2
  .prologue
  .line 679
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Card$5;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 5
  .prologue
  .line 682
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card$5;->this$0:Lcom/techno/technoui/l51/L51Card;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card$5;->this$0:Lcom/techno/technoui/l51/L51Card;
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card$5;->this$0:Lcom/techno/technoui/l51/L51Card;
    invoke-virtual { v2 }, Lcom/techno/technoui/l51/L51Card;->getTranslationX()F
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/l51/L51Card;->alphaForOffset(F)F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Card;->setAlpha(F)V
  .line 683
    return-void
.end method
