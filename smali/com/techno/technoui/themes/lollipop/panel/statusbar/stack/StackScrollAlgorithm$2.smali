.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "StackScrollAlgorithm.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->notifyChildrenChanged(Landroid/view/ViewGroup;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;

.field final synthetic val$hostView:Landroid/view/ViewGroup;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;Landroid/view/ViewGroup;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 821
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;->val$hostView:Landroid/view/ViewGroup;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 824
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$2;->val$hostView:Landroid/view/ViewGroup;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;->access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;Landroid/view/ViewGroup;)V
  .line 825
    return-void
.end method
