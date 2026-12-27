.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Wave32.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)V
  .registers 2
  .prologue
  .line 408
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v0
    const/4 v1, 3
    if-ne v0, v1, :L0
  .line 414
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$002(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;I)I
  :L0
  .line 417
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$000(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;)I
    move-result v0
    const/4 v1, 5
    if-ne v0, v1, :L1
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->access$002(Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;I)I
  :L1
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32$1;->this$0:Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/Wave32;->invalidate()V
  .line 422
    return-void
.end method
