.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView$1;
.super Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;
.source "KeyguardStatusView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;)V
  .registers 2
  .prologue
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardUpdateMonitorCallback;-><init>()V
    return-void
.end method

.method onKeyguardVisibilityChanged(Z)V
  .registers 3
  .prologue
  .line 58
    if-eqz p1, :L0
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->refresh()V
  :L0
  .line 62
    return-void
.end method

.method public onTimeChanged()V
  .registers 2
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardStatusView;->refresh()V
  .line 54
    return-void
.end method
