.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "StackStateAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->processAnimationEvents(Ljava/util/ArrayList;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;

.field final synthetic val$changingView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 809
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;->val$changingView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 813
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator;->mHostLayout:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackStateAnimator$10;->val$changingView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
  .line 814
    return-void
.end method
