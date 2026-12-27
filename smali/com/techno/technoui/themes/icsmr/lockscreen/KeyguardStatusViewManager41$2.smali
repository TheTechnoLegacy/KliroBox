.class public Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
.source "KeyguardStatusViewManager41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;)V
  .registers 2
  .prologue
  .line 667
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$2;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 3
  .prologue
  .line 670
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$2;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$1000(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .line 671
    return-void
.end method
