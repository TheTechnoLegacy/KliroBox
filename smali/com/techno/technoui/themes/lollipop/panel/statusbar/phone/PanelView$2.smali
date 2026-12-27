.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PanelView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->runPeekAnimation()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mCancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)V
  .registers 2
  .prologue
  .line 150
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 155
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->mCancelled:Z
  .line 156
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$202(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .line 161
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;)Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->mCancelled:Z
    if-nez v0, :L0
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->postOnAnimation(Ljava/lang/Runnable;)V
  :L0
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;->access$302(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/PanelView;Z)Z
  .line 170
    return-void
.end method
