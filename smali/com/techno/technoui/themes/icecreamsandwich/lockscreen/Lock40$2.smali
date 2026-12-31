.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Lock40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)V
  .registers 2
  .prologue
  .line 339
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$2;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/Lock40$UnlockWidgetCommonMethods;->ping()V
  .line 342
    return-void
.end method
