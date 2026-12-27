.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "StackScrollerDecorView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->animateText(ZLjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;

.field final synthetic val$onFinishedRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 93
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;->val$onFinishedRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->access$002(Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;Z)Z
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;->val$onFinishedRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView$1;->val$onFinishedRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 100
    return-void
.end method
