.class public Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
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
  .line 164
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout$4;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/SlidingChallengeLayout;->completeChallengeScroll()V
  .line 167
    return-void
.end method
