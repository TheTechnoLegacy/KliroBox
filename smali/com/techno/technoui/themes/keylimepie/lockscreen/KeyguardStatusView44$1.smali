.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44$1;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
.source "KeyguardStatusView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;)V
  .registers 2
  .prologue
  .line 43
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;-><init>()V
    return-void
.end method

.method onKeyguardVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 52
    if-eqz p1, :L0
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->refresh()V
  :L0
  .line 56
    return-void
.end method

.method public onTimeChanged()V
  .registers 2
  .prologue
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardStatusView44;->refresh()V
  .line 48
    return-void
.end method
