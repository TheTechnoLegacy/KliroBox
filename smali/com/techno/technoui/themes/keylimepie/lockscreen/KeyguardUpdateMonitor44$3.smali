.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;
.super Landroid/database/ContentObserver;
.source "KeyguardUpdateMonitor44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->watchForDeviceProvisioning()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Landroid/os/Handler;)V
  .registers 3
  .prologue
  .line 359
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    invoke-direct { p0, p2 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method public onChange(Z)V
  .registers 5
  .prologue
  .line 362
    invoke-super { p0, p1 }, Landroid/database/ContentObserver;->onChange(Z)V
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->access$1200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Z
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->access$1102(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;Z)Z
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->access$1100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Z
    move-result v0
    if-eqz v0, :L0
  .line 365
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Landroid/os/Handler;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;->access$600(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitor44;)Landroid/os/Handler;
    move-result-object v1
    const/16 v2, 308
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L0
  .line 368
    return-void
.end method
