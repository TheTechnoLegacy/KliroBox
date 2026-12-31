.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardScreenCallback40;
.source "Lock40.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;-><init>(Landroid/content/Context;Lcom/techno/technoui/themes/common/lockscreen/LockScreen;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)V
  .registers 2
  .prologue
  .line 212
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public goToUnlockScreen()V
  .registers 2
  .prologue
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$600(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/common/lockscreen/LockScreen;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->unlockHide()V
  .line 215
    return-void
.end method

.method public pokeWakelock()V
  .registers 1
  .prologue
  .line 218
    return-void
.end method

.method public pokeWakelock(I)V
  .registers 2
  .prologue
  .line 221
    return-void
.end method

.method public recreateMe(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 227
    return-void
.end method

.method public takeEmergencyCallAction()V
  .registers 1
  .prologue
  .line 224
    return-void
.end method
