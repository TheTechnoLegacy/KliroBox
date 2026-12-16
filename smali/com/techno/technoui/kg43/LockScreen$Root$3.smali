.class Lcom/techno/technoui/kg43/LockScreen$Root$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "LockScreen.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/kg43/LockScreen$Root;->buildEca()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/kg43/LockScreen$Root;

.method constructor <init>(Lcom/techno/technoui/kg43/LockScreen$Root;)V
  .registers 2
  .prologue
  .line 390
    iput-object p1, p0, Lcom/techno/technoui/kg43/LockScreen$Root$3;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 393
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$3;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "com.android.phone.EmergencyDialer.DIAL"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/kg43/LockScreen;->launch(Landroid/content/Intent;)V
  .line 394
    iget-object v0, p0, Lcom/techno/technoui/kg43/LockScreen$Root$3;->this$0:Lcom/techno/technoui/kg43/LockScreen$Root;
    iget-object v0, v0, Lcom/techno/technoui/kg43/LockScreen$Root;->ls:Lcom/techno/technoui/kg43/LockScreen;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/LockScreen;->hide()V
  .line 395
    return-void
.end method
