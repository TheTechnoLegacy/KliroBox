.class Lcom/techno/technoui/kg43/LockScreen$Root$2$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/kg43/LockScreen$Root$2;->onTrigger(Landroid/view/View;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/kg43/LockScreen$Root$2;

.method constructor <init>(Lcom/techno/technoui/kg43/LockScreen$Root$2;)V
  .registers 2
  .prologue
  .line 345
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2$1;->this$1:Lcom/techno/technoui/kg43/LockScreen$Root$2;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 348
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$2$1;->this$1:Lcom/techno/technoui/kg43/LockScreen$Root$2;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root$2;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->hide()V
  .line 349
    return-void
.end method
