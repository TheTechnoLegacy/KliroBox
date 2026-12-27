.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardAffordanceView51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;)V
  .registers 2
  .prologue
  .line 95
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$4;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51$4;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;->access$302(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceView51;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 99
    return-void
.end method
