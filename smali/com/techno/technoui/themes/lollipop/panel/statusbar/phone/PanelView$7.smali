.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->startUnlockHintAnimationPhase1(Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;

.field final synthetic val$onAnimationFinished:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 852
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 857
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->mCancelled:Z
  .line 858
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 862
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->mCancelled:Z
    if-eqz v0, :L1
  .line 863
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 864
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 868
    return-void
  :L1
  .line 866
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$7;->val$onAnimationFinished:Ljava/lang/Runnable;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Ljava/lang/Runnable;)V
    goto :L0
.end method
