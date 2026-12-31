.class Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/lockscreen/PatternScreenCallback;
.source "PatternHost.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lockscreen/PatternHost;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/techno/technoui/themes/common/lockscreen/PatternGate$Result;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternHost;

.method constructor <init>(Lcom/techno/technoui/themes/common/lockscreen/PatternHost;)V
  .registers 2
  .prologue
  .line 34
    iput-object p1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternHost;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public doesFallbackUnlockScreenExist()Z
  .registers 2
  .prologue
  .line 52
    const/4 v0, 0
    return v0
.end method

.method public forgotPattern(Z)V
  .registers 2
  .prologue
  .line 55
    return-void
.end method

.method public goToUnlockScreen()V
  .registers 1
  .prologue
  .line 36
    return-void
.end method

.method public isVerifyUnlockOnly()Z
  .registers 2
  .prologue
  .line 57
    const/4 v0, 0
    return v0
.end method

.method public keyguardDone(Z)V
  .registers 4
  .prologue
  .line 62
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v1, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1$1;-><init>(Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;Z)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 67
    return-void
.end method

.method public pokeWakelock()V
  .registers 1
  .prologue
  .line 38
    return-void
.end method

.method public pokeWakelock(I)V
  .registers 2
  .prologue
  .line 40
    return-void
.end method

.method public recreateMe(Landroid/content/res/Configuration;)V
  .registers 2
  .prologue
  .line 50
    return-void
.end method

.method public reportFailedUnlockAttempt()V
  .registers 1
  .prologue
  .line 69
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->access$108()I
  .line 70
    return-void
.end method

.method public reportSuccessfulUnlockAttempt()V
  .registers 2
  .prologue
  .line 72
    const/4 v0, 0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->access$102(I)I
  .line 73
    return-void
.end method

.method public takeEmergencyCallAction()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .prologue
  .line 43
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.DIAL"
    const-string v2, "tel:"
    invoke-static { v2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 44
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 45
    iget-object v1, p0, Lcom/techno/technoui/themes/common/lockscreen/PatternHost$1;->this$0:Lcom/techno/technoui/themes/common/lockscreen/PatternHost;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternHost;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 48
    return-void
  :L2
  .line 46
    move-exception v0
    goto :L1
.end method
