.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "KeyguardHostView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .registers 2
  .prologue
  .line 154
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method public onBootCompleted()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$000(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
    move-result v0
    if-eqz v0, :L0
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->checkAppWidgetConsistency()V
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    iget-object v0, v0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->mSwitchPageRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$002(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;Z)Z
  :L0
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)Z
    move-result v0
    if-eqz v0, :L1
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;)V
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->access$102(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;Z)Z
  :L1
  .line 166
    return-void
.end method
