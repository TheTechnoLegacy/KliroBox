.class public Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->animateScroll(F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;

.field final synthetic val$from:F

.field final synthetic val$to:F

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;FF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 1283
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iput p2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->val$from:F
    iput p3, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->val$to:F
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 6
  .prologue
  .line 1286
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    iget v2, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->val$from:F
    iget v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->val$to:F
    iget v3, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->val$from:F
    sub-float v3, v0, v3
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    mul-float/2addr v0, v3
    add-float/2addr v0, v2
    iput v0, v1, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->scroll:F
  .line 1287
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51$5;->this$0:Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle$Stack51;->update(Z)V
  .line 1288
    return-void
.end method
