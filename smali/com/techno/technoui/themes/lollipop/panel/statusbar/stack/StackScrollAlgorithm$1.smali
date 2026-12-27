.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLayoutChangeListener;
.source "StackScrollAlgorithm.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->updateFirstChildMaxSizeToMaxHeight()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)V
  .registers 2
  .prologue
  .line 772
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
  .registers 13
  .prologue
  .line 777
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v0
    if-eqz v0, :L1
  .line 778
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
  .line 779
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    move-result-object v2
  .line 778
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;Landroid/view/View;)I
    move-result v1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->access$102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;I)I
  :L0
  .line 783
    invoke-virtual { p1, p0 }, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 784
    return-void
  :L1
  .line 781
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->access$102(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;I)I
    goto :L0
.end method
