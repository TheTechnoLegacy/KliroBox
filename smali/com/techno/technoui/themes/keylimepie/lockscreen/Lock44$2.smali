.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Lock44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->onAttachedToWindow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;)V
  .registers 2
  .prologue
  .line 69
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    const-string v2, "clock_view"
    invoke-static { v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 72
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    const-string v3, "glow_pad_view"
    invoke-static { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->id(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->findViewById(I)Landroid/view/View;
    move-result-object v2
  .line 73
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    iget-object v3, v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getWidth()I
    move-result v3
    if-eqz v3, :L0
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    iget-object v3, v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->getHeight()I
    move-result v3
    if-eqz v3, :L0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v3
    if-eqz v3, :L0
  .line 74
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    if-nez v2, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L4
  :L0
    const/4 v0, 1
  :L1
  .line 75
    if-eqz v0, :L2
  .line 76
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "Lock layout check failed (tap to close)\n"
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 77
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->host:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;
    invoke-static { v2, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->access$000(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .line 78
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;->access$100(Lcom/techno/technoui/themes/keylimepie/lockscreen/Lock44;Ljava/lang/String;)V
  :L2
  .line 80
    return-void
  :L3
  .line 74
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v0
    if-eqz v0, :L0
  :L4
    move v0, v1
    goto :L1
.end method
