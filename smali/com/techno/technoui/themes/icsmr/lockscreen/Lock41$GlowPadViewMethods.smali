.class public Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;
.implements Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
.source "Lock41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "GlowPadViewMethods"
.end annotation

.field private final mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .registers 3
  .prologue
  .line 94
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 95
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
  .line 96
    return-void
.end method

.method private launchActivity(Landroid/content/Intent;)V
  .registers 3
  .prologue
  .line 166
    const/high16 v0, 0x34000000
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 172
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$800(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->launch(Landroid/content/Intent;)V
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$800(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 174
    return-void
.end method

.method public cleanUp()V
  .registers 3
  .prologue
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setOnTriggerListener(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$OnTriggerListener;)V
  .line 206
    return-void
.end method

.method public getTargetPosition(I)I
  .registers 3
  .prologue
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getTargetPosition(I)I
    move-result v0
    return v0
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .prologue
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    return-object v0
.end method

.method public isTargetPresent(I)Z
  .registers 4
  .prologue
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getTargetPosition(I)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public onFinishFinalAnimation()V
  .registers 1
  .prologue
  .line 210
    return-void
.end method

.method public onGrabbed(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 137
    return-void
.end method

.method public onGrabbedStateChange(Landroid/view/View;I)V
  .registers 4
  .prologue
  .line 179
    if-eqz p2, :L0
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$600(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->pokeWakelock()V
  :L0
  .line 182
    return-void
.end method

.method public onReleased(Landroid/view/View;I)V
  .registers 3
  .prologue
  .line 141
    return-void
.end method

.method public onTrigger(Landroid/view/View;I)V
  .registers 7
  .prologue
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getResourceIdForTarget(I)I
    move-result v0
  .line 145
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v2, "i41_ic_action_assist_generic"
    const-string v3, "drawable"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L3
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$400(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Landroid/content/Intent;
    move-result-object v0
  .line 147
    if-eqz v0, :L2
  .line 148
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->launchActivity(Landroid/content/Intent;)V
  :L0
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$600(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->pokeWakelock()V
  :L1
  .line 163
    return-void
  :L2
  .line 150
    const-string v0, "LockScreen"
    const-string v1, "Failed to get intent for assist activity"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L0
  :L3
  .line 153
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v2, "i41_ic_lockscreen_camera"
    const-string v3, "drawable"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L4
  .line 154
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->launchActivity(Landroid/content/Intent;)V
  .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$600(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->pokeWakelock()V
    goto :L1
  :L4
  .line 156
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v2, "i41_ic_lockscreen_silent"
    const-string v3, "drawable"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L5
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$700(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$600(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->pokeWakelock()V
    goto :L1
  :L5
  .line 159
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v2, "i41_ic_lockscreen_unlock"
    const-string v3, "drawable"
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-eq v0, v1, :L6
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v2, "i41_ic_lockscreen_unlock_phantom"
    const-string v3, "drawable"
  .line 160
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :L1
  :L6
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$600(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;->goToUnlockScreen()V
    goto :L1
.end method

.method public ping()V
  .registers 2
  .prologue
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->ping()V
  .line 194
    return-void
.end method

.method public reset(Z)V
  .registers 3
  .prologue
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->reset(Z)V
  .line 190
    return-void
.end method

.method public setEnabled(IZ)V
  .registers 4
  .prologue
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setEnableTarget(IZ)V
  .line 198
    return-void
.end method

.method public updateResources()V
  .registers 9
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$000(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
    move-result v0
    if-eqz v0, :L0
  :L0
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v3, "kg41_lockscreen_targets_with_camera"
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$200(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;)I
    move-result v0
  .line 111
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->getTargetResourceId()I
    move-result v3
    if-eq v3, v0, :L1
  .line 112
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->setTargetResources(I)V
  :L1
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$300(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
    move-result v0
    if-nez v0, :L2
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$400(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Landroid/content/Intent;
    move-result-object v0
  .line 117
    if-eqz v0, :L2
  .line 118
    invoke-virtual { v0 }, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v0
  .line 119
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    const-string v4, "com.android.systemui.action_assist_icon_google"
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v6, "i41_ic_action_assist_generic"
    const-string v7, "drawable"
  .line 121
    invoke-static { v5, v6, v7 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
  .line 119
    invoke-virtual { v3, v0, v4, v5 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->replaceTargetDrawablesIfPresent(Landroid/content/ComponentName;Ljava/lang/String;I)Z
    move-result v3
  .line 123
    if-nez v3, :L2
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->mGlowPadView:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    const-string v4, "com.android.systemui.action_assist_icon"
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v6, "i41_ic_action_assist_generic"
    const-string v7, "drawable"
  .line 125
    invoke-static { v5, v6, v7 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
  .line 123
    invoke-virtual { v3, v0, v4, v5 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->replaceTargetDrawablesIfPresent(Landroid/content/ComponentName;Ljava/lang/String;I)Z
    move-result v3
    if-nez v3, :L2
  .line 126
    const-string v3, "LockScreen"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "Couldn't grab icon from package "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v3, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v3, "i41_ic_lockscreen_camera"
    const-string v4, "drawable"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$000(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
    move-result v0
    if-nez v0, :L5
    move v0, v1
  :L3
    invoke-virtual { p0, v3, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->setEnabled(IZ)V
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    const-string v3, "i41_ic_action_assist_generic"
    const-string v4, "drawable"
    invoke-static { v0, v3, v4 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$500(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v3 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$300(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Z
    move-result v3
    if-nez v3, :L6
  :L4
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$GlowPadViewMethods;->setEnabled(IZ)V
  .line 133
    return-void
  :L5
    move v0, v2
  .line 131
    goto :L3
  :L6
    move v1, v2
  .line 132
    goto :L4
.end method
