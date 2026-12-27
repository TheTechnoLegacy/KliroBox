.class public Lcom/techno/technoui/themes/common/assist/AssistHost$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "AssistHost.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/assist/AssistHost;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;

.method constructor <init>(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .registers 2
  .prologue
  .line 172
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$2;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$2;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$602(Lcom/techno/technoui/themes/common/assist/AssistHost;Z)Z
  :L0
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$2;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$700(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->performHapticFeedback(I)Z
  :L1
  .line 180
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost$2;->this$0:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->access$800(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .line 181
    return-void
  :L2
  .line 177
    move-exception v0
    goto :L1
.end method
