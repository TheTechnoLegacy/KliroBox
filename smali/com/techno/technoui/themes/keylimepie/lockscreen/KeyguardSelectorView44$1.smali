.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$OnTriggerListener;
.source "KeyguardSelectorView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)V
  .registers 2
  .prologue
  .line 53
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onFinishFinalAnimation()V
  .registers 1
  .prologue
  .line 92
    return-void
.end method

.method public onGrabbed(Landroid/view/View;I)V
  .registers 7
  .prologue
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    const-wide/16 v2, 0
    invoke-interface { v0, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Landroid/view/View;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->doTransition(Landroid/view/View;F)V
  .line 84
    return-void
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 88
    return-void
.end method

.method public onReleased(Landroid/view/View;I)V
  .registers 6
  .prologue
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$400(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Z
    move-result v0
    if-nez v0, :L0
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$500(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Landroid/view/View;
    move-result-object v1
    const/high16 v2, 0x3f800000
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->doTransition(Landroid/view/View;F)V
  :L0
  .line 79
    return-void
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 11
  .prologue
    const/4 v2, 0
    const-wide/16 v6, 0
    const/4 v4, 0
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    move-result-object v0
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;->getResourceIdForTarget(I)I
    move-result v0
  .line 57
    const-string v1, "ic_action_assist_generic"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L3
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Landroid/content/Intent;
    move-result-object v1
  .line 59
    if-eqz v1, :L2
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    move-result-object v0
    const/4 v3, 1
    move-object v5, v4
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchActivity(Landroid/content/Intent;ZZLandroid/os/Handler;Ljava/lang/Runnable;)V
  :L0
  .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0, v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
  :L1
  .line 73
    return-void
  :L2
  .line 62
    const-string v0, "SecuritySelectorView"
    const-string v1, "Failed to get intent for assist activity"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
  :L3
  .line 65
    const-string v1, "ic_lockscreen_camera"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L4
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    move-result-object v0
    invoke-virtual { v0, v4, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchCamera(Landroid/os/Handler;Ljava/lang/Runnable;)V
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0, v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
    goto :L1
  :L4
  .line 68
    const-string v1, "ic_lockscreen_unlock_phantom"
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v1
    if-eq v0, v1, :L5
    const-string v1, "ic_lockscreen_unlock"
  .line 69
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->drawable(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L1
  :L5
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0, v6, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->userActivity(J)V
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;->access$300(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSelectorView44;)Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
    invoke-interface { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->dismiss(Z)V
    goto :L1
.end method
