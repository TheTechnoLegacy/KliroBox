.class public Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SlidingChallengeLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->fadeChallenge(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;

.field final synthetic val$show:Z

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;Z)V
  .registers 3
  .prologue
  .line 1021
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;->val$show:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 1028
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;->val$show:Z
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;Z)V
  .line 1029
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 1024
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$9;->val$show:Z
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;Z)V
  .line 1025
    return-void
.end method
