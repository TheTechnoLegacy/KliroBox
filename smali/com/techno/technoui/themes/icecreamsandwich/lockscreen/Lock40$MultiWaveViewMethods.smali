.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40$OnTriggerListener;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
.source "Lock40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "MultiWaveViewMethods"
.end annotation

.field private mCameraDisabled:Z

.field private final mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;)V
  .registers 6
  .prologue
    const/4 v0, 1
  .line 84
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 85
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
  .line 86
    invoke-static { p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternUtils40;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;
    move-result-object v1
    const/4 v2, 0
  .line 87
    invoke-virtual { v1, v2 }, Landroid/app/admin/DevicePolicyManager;->getCameraDisabled(Landroid/content/ComponentName;)Z
    move-result v1
  .line 88
    if-eqz v1, :L1
  .line 89
    const-string v1, "LockScreen"
    const-string v2, "Camera disabled by Device Policy"
    invoke-static { v1, v2 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  .line 90
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mCameraDisabled:Z
  :L0
  .line 97
    return-void
  :L1
  .line 94
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->getTargetResourceId()I
    move-result v1
    const-string v2, "kg40_lockscreen_targets_with_camera"
  .line 95
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Ljava/lang/String;)I
    move-result v2
    if-eq v1, v2, :L3
  :L2
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mCameraDisabled:Z
    goto :L0
  :L3
    const/4 v0, 0
    goto :L2
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .prologue
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    return-object v0
.end method

.method public onGrabbed(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 113
    return-void
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 140
    if-eqz p2, :L0
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->pokeWakelock()V
  :L0
  .line 143
    return-void
.end method

.method public onReleased(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 117
    return-void
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 5
  .prologue
  .line 120
    if-eqz p2, :L0
    const/4 v0, 1
    if-ne p2, v0, :L2
  :L0
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->goToUnlockScreen()V
  :L1
  .line 135
    return-void
  :L2
  .line 122
    const/4 v0, 2
    if-eq p2, v0, :L3
    const/4 v0, 3
    if-ne p2, v0, :L1
  :L3
  .line 123
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mCameraDisabled:Z
    if-nez v0, :L4
  .line 125
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 126
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 127
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  .line 128
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->goToUnlockScreen()V
    goto :L1
  :L4
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;->updateResources()V
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->pokeWakelock()V
    goto :L1
.end method

.method public ping()V
  .registers 2
  .prologue
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->ping()V
  .line 155
    return-void
.end method

.method public reset(Z)V
  .registers 3
  .prologue
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->reset(Z)V
  .line 151
    return-void
.end method

.method public updateResources()V
  .registers 3
  .prologue
  .line 101
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mCameraDisabled:Z
    if-eqz v0, :L2
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    const-string v1, "kg40_lockscreen_targets_when_silent"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Ljava/lang/String;)I
    move-result v0
  :L0
  .line 108
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->mMultiWaveView:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Mw40;->setTargetResources(I)V
  .line 109
    return-void
  :L1
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    const-string v1, "kg40_lockscreen_targets_when_soundon"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Ljava/lang/String;)I
    move-result v0
    goto :L0
  :L2
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$MultiWaveViewMethods;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    const-string v1, "kg40_lockscreen_targets_with_camera"
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;Ljava/lang/String;)I
    move-result v0
    goto :L0
.end method
