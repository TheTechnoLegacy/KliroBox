.class public Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "SlidingChallengeLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;)V
  .registers 2
  .prologue
  .line 177
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$6;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$6;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->isChallengeShowing()Z
    move-result v0
    if-nez v0, :L0
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$6;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->showChallenge(Z)V
  :L0
  .line 183
    return-void
.end method
