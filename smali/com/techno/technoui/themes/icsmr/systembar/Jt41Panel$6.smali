.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->fade(Landroid/view/View;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.field final synthetic val$in:Landroid/view/View;

.field final synthetic val$out:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 425
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->val$out:Landroid/view/View;
    iput-object p3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->val$in:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->val$out:Landroid/view/View;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->val$in:Landroid/view/View;
    invoke-virtual { v0, v4 }, Landroid/view/View;->setVisibility(I)V
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->val$in:Landroid/view/View;
    const-string v1, "alpha"
    const/4 v2, 2
    new-array v2, v2, [F
    fill-array-data v2, :L2
    invoke-static { v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 431
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->val$in:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
    move-result-object v1
    if-ne v0, v1, :L1
  .line 432
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$500(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  :L0
  .line 437
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$800(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)V
  .line 438
    return-void
  :L1
  .line 434
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$600(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/widget/ImageView;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 435
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$6;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$700(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L0
  .line 430
  :L2
  .array-data 4
    0x0
    0x3f800000
  .end array-data
.end method
