.class public Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$3;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
.source "Lock41.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .registers 2
  .prologue
  .line 305
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$3;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public goToUnlockScreen()V
  .registers 2
  .prologue
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$3;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$800(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 308
    return-void
.end method

.method public pokeWakelock()V
  .registers 1
  .prologue
  .line 311
    return-void
.end method

.method public pokeWakelock(I)V
  .registers 2
  .prologue
  .line 314
    return-void
.end method

.method public recreateMe(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 320
    return-void
.end method

.method public takeEmergencyCallAction()V
  .registers 1
  .prologue
  .line 317
    return-void
.end method
