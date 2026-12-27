.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "DigitalClock40.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;

.field final synthetic val$clock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;

.field final synthetic val$timezoneChanged:Z

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;ZLcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 78
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver;
    iput-boolean p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;->val$timezoneChanged:Z
    iput-object p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;->val$clock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 80
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;->val$timezoneChanged:Z
    if-eqz v0, :L0
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;->val$clock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->access$002(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;Ljava/util/Calendar;)Ljava/util/Calendar;
  :L0
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40$TimeChangedReceiver$1;->val$clock:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/DigitalClock40;->updateTime()V
  .line 84
    return-void
.end method
