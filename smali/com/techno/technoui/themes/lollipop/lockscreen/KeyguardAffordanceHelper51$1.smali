.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KeyguardAffordanceHelper51.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;)V
  .registers 2
  .prologue
  .line 65
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$002(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Landroid/animation/Animator;)Landroid/animation/Animator;
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51$1;->this$0:Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;->access$100(Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardAffordanceHelper51;Z)V
  .line 70
    return-void
.end method
