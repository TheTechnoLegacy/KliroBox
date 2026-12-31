.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SlidingChallengeLayout44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->hideBouncer()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
  .registers 2
  .prologue
  .line 510
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 513
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$8;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 514
    return-void
.end method
