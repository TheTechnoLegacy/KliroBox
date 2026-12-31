.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;
.super Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;
.source "KeyguardHostView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .registers 2
  .prologue
  .line 155
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardUpdateMonitorCallback44;-><init>()V
    return-void
.end method

.method public onBootCompleted()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
    move-result v0
    if-eqz v0, :L0
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->checkAppWidgetConsistency()V
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$002(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;Z)Z
  :L0
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)Z
    move-result v0
    if-eqz v0, :L1
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$200(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;)V
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->access$102(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;Z)Z
  :L1
  .line 167
    return-void
.end method
