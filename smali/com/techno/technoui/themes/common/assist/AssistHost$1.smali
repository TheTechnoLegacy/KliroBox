.class public Lcom/techno/technoui/themes/common/assist/AssistHost$1;
.super Landroid/os/Handler;
.source "AssistHost.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/assist/AssistHost;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;

.method constructor <init>(Lcom/techno/technoui/themes/common/assist/AssistHost;Landroid/os/Looper;)V
  .registers 3
  .prologue
  .line 39
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-direct { p0, p2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 4
  .prologue
  .line 42
    iget v0, p1, Landroid/os/Message;->what:I
    packed-switch v0, :L3
  :L0
  .line 56
    return-void
  :L1
  .line 44
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$000(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$100(Lcom/techno/technoui/themes/common/assist/AssistHost;)Z
    move-result v0
    if-eqz v0, :L0
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$200(Lcom/techno/technoui/themes/common/assist/AssistHost;Z)V
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$300(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
    goto :L0
  :L2
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$000(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$400(Lcom/techno/technoui/themes/common/assist/AssistHost;)Z
    move-result v0
    if-eqz v0, :L0
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$200(Lcom/techno/technoui/themes/common/assist/AssistHost;Z)V
  .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$500(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
    goto :L0
  .line 42
  :L3
  .packed-switch 1024
    :L1
    :L2
  .end packed-switch
.end method
