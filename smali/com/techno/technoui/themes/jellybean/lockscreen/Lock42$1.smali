.class public Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Lock42.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->onAttachedToWindow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;)V
  .registers 2
  .prologue
  .line 42
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 44
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    const-string v2, "clock_view"
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 45
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    const-string v3, "glow_pad_view"
    invoke-static { v3 }, Lcom/techno/technoui/themes/common/lockscreen/K;->id(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->findViewById(I)Landroid/view/View;
    move-result-object v2
  .line 46
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    iget-object v3, v3, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getWidth()I
    move-result v3
    if-eqz v3, :L0
    iget-object v3, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    iget-object v3, v3, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;->getHeight()I
    move-result v3
    if-eqz v3, :L0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v3
    if-eqz v3, :L0
  .line 47
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    if-nez v2, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->active(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L4
  :L0
    const/4 v0, 1
  :L1
  .line 48
    if-eqz v0, :L2
  .line 49
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "Lock layout check failed (tap to close)\n"
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 50
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    iget-object v2, v2, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->host:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardHostView;
    invoke-static { v2, v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->access$000(Landroid/view/View;ILjava/lang/StringBuilder;)V
  .line 51
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42$1;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;->access$100(Lcom/techno/technoui/themes/jellybean/lockscreen/Lock42;Ljava/lang/String;)V
  :L2
  .line 53
    return-void
  :L3
  .line 47
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v0
    if-eqz v0, :L0
  :L4
    move v0, v1
    goto :L1
.end method
