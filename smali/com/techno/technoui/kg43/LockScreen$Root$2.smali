.class Lcom/techno/technoui/kg43/LockScreen$Root$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/kg43/GlowPadView$OnTriggerListener;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/kg43/LockScreen$Root;->build()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/kg43/LockScreen$Root;

.method constructor <init>(Lcom/techno/technoui/kg43/LockScreen$Root;)V
  .registers 2
  .prologue
  .line 328
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onFinishFinalAnimation()V
  .registers 1
  .prologue
  .line 359
    return-void
.end method

.method public onGrabbed(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 331
    return-void
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 355
    return-void
.end method

.method public onReleased(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 335
    return-void
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 7
  .prologue
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->glow:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/kg43/GlowPadView;->getResourceIdForTarget(I)I
    move-result v0
  .line 340
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    const-string v2, "kgv_ic_lockscreen_camera"
    const-string v3, "drawable"
    invoke-virtual { v1, v2, v3 }, Lcom/techno/technoui/kg43/LockScreen$Root;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L1
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/LockScreen;->launch(Landroid/content/Intent;)V
  :L0
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen;->h:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/kg43/LockScreen$Root$2$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/kg43/LockScreen$Root$2$1;-><init>(Lcom/techno/technoui/kg43/LockScreen$Root$2;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 351
    return-void
  :L1
  .line 342
    iget-object v1, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    const-string v2, "kgv_ic_action_assist_generic"
    const-string v3, "drawable"
    invoke-virtual { v1, v2, v3 }, Lcom/techno/technoui/kg43/LockScreen$Root;->rid(Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L0
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.ASSIST"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/LockScreen;->launch(Landroid/content/Intent;)V
    goto :L0
.end method
