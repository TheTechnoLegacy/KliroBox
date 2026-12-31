.class public Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;
.super Landroid/content/BroadcastReceiver;
.source "L51Battery.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;)V
  .registers 2
  .prologue
  .line 47
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 8
  .prologue
    const/4 v0, 0
  .line 50
    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  :L0
  .line 58
    return-void
  :L1
  .line 53
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    const/high16 v2, 0x42c80000
    const-string v3, "level"
    invoke-virtual { p2, v3, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v2, v3
    const-string v3, "scale"
    const/16 v4, 100
  .line 54
    invoke-virtual { p2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, v1, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
  .line 55
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    const-string v2, "plugged"
    invoke-virtual { p2, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    if-eqz v2, :L2
    const/4 v0, 1
  :L2
    iput-boolean v0, v1, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->plugged:Z
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Battery "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    iget v2, v2, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->level:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " percent."
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery$1;->this$0:Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/statusbar/L51Battery;->postInvalidate()V
    goto :L0
.end method
