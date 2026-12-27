.class public Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;
.super Landroid/content/BroadcastReceiver;
.source "BatStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;

.method constructor <init>(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)V
  .registers 2
  .prologue
  .line 115
    iput-object p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 9
  .prologue
    const/4 v5, 2
    const/4 v2, 1
    const/4 v1, 0
  .line 118
    const-string v0, "scale"
    const/16 v3, 100
    invoke-virtual { p2, v0, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 119
    iget-object v3, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    const-string v4, "level"
    invoke-virtual { p2, v4, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
    mul-int/lit8 v4, v4, 100
    div-int v0, v4, v0
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$002(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .line 120
    const-string v0, "status"
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 121
    iget-object v4, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    if-eq v3, v5, :L0
    const/4 v0, 5
    if-ne v3, v0, :L4
    const-string v0, "plugged"
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L4
  :L0
    move v0, v2
  :L1
    invoke-static { v4, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$102(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;Z)Z
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$202(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .line 123
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    const-string v4, "plugged"
    invoke-virtual { p2, v4, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4
    if-eqz v4, :L5
  :L2
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$302(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;Z)Z
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$400(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)Ljava/lang/Runnable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$502(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .line 126
    if-ne v3, v5, :L3
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$400(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)Ljava/lang/Runnable;
    move-result-object v1
    const-wide/16 v2, 50
    invoke-virtual { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->postDelayed(Ljava/lang/Runnable;J)Z
  :L3
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->requestLayout()V
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$1;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->invalidate()V
  .line 131
    return-void
  :L4
    move v0, v1
  .line 121
    goto :L1
  :L5
    move v2, v1
  .line 123
    goto :L2
.end method
