.class public Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardUpdateMonitor40$SimStateCallback;
.source "Lock41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .registers 2
  .prologue
  .line 249
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$2;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSimStateChanged(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;)V
  .registers 3
  .prologue
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$2;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$1000(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)V
  .line 252
    return-void
.end method
