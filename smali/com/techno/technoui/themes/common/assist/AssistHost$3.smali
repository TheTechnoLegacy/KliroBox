.class public Lcom/techno/technoui/themes/common/assist/AssistHost$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "AssistHost.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/assist/AssistHost;->updateSearchPanel()Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;

.method constructor <init>(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .registers 2
  .prologue
  .line 283
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$3;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/16 v3, 1025
  .line 285
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 286
    const/4 v1, 4
    if-eq v0, v1, :L0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$3;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
  .line 288
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    float-to-int v2, v2
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$900(Lcom/techno/technoui/themes/common/assist/AssistHost;II)Z
    move-result v0
    if-nez v0, :L2
  :L0
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$3;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$1000(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/os/Handler;->removeMessages(I)V
  .line 290
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$3;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$1000(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/os/Handler;->sendEmptyMessage(I)Z
  .line 291
    const/4 v0, 1
  :L1
  .line 293
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
