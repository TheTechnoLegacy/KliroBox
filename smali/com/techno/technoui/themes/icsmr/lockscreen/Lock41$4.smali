.class public Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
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
  .line 464
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$4;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 466
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$4;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;->access$900(Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41;)Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/Lock41$UnlockWidgetCommonMethods;->ping()V
  .line 467
    return-void
.end method
