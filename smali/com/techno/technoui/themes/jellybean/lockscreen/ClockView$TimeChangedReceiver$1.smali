.class public Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ClockView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;

.field final synthetic val$clock:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;

.field final synthetic val$timezoneChanged:Z

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;ZLcom/techno/technoui/themes/jellybean/lockscreen/ClockView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 73
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;->val$timezoneChanged:Z
    iput-object p3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;->val$clock:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 75
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;->val$timezoneChanged:Z
    if-eqz v0, :L0
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;->val$clock:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->access$002(Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;Ljava/util/Calendar;)Ljava/util/Calendar;
  :L0
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView$TimeChangedReceiver$1;->val$clock:Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/ClockView;->updateTime()V
  .line 79
    return-void
.end method
