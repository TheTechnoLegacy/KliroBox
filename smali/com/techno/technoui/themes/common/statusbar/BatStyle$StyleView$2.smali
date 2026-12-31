.class public Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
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
  .line 134
    iput-object p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v2, 2
    const/4 v0, 0
  .line 137
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$600(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)Z
    move-result v1
    if-eqz v1, :L3
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$200(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
    move-result v1
    if-eq v1, v2, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$500(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
    move-result v1
    if-eqz v1, :L1
  :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$200(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
    move-result v1
    const/4 v2, 5
    if-ne v1, v2, :L4
  :L1
  .line 138
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$502(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  :L2
  .line 144
    return-void
  :L3
  .line 137
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$200(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
    move-result v1
    if-ne v1, v2, :L1
  :L4
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$500(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
    move-result v2
    const/16 v3, 360
    if-le v2, v3, :L6
  :L5
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$502(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;I)I
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->invalidate()V
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    const-wide/16 v2, 50
    invoke-virtual { v0, p0, v2, v3 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L2
  :L6
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$2;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->access$500(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)I
    move-result v0
    add-int/lit8 v0, v0, 3
    goto :L5
.end method
