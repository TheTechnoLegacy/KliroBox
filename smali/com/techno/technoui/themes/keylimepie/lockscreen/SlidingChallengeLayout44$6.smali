.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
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
  .line 177
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->isChallengeShowing()Z
    move-result v0
    if-nez v0, :L0
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;->showChallenge(Z)V
  :L0
  .line 183
    return-void
.end method
