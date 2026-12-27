.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ActivatableNotificationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->startAppearAnimation(ZFJJLjava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mWasCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.field final synthetic val$onFinishedRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Ljava/lang/Runnable;)V
  .registers 3
  .prologue
  .line 588
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->val$onFinishedRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 610
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->mWasCancelled:Z
  .line 611
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 593
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->val$onFinishedRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 594
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->val$onFinishedRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 596
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->mWasCancelled:Z
    if-nez v0, :L1
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    const/high16 v1, 0xbf800000
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$402(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;F)F
  .line 598
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setOutlineRect(Landroid/graphics/RectF;)V
  .line 599
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;Z)V
  :L1
  .line 601
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 605
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView$6;->mWasCancelled:Z
  .line 606
    return-void
.end method
