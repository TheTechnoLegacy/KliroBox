.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$7;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardAffordanceView51.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->setCircleRadius(FZZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .registers 2
  .prologue
  .line 315
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$7;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$7;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->access$500(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 319
    return-void
.end method
