.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SlidingChallengeLayout44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;)V
  .registers 2
  .prologue
  .line 164
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->completeChallengeScroll()V
  .line 167
    return-void
.end method
