.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$16;
.super Landroid/animation/AnimatorListenerAdapter;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->animateExtra(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field cancelled:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.field final synthetic val$lp:Landroid/view/ViewGroup$LayoutParams;

.field final synthetic val$open:Z

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Landroid/view/ViewGroup$LayoutParams;Z)V
  .registers 4
  .prologue
  .line 717
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    iput-boolean p3, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->val$open:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 722
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->cancelled:Z
  .line 723
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L5
  .registers 5
  .prologue
  .line 727
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->cancelled:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    if-nez v0, :L1
  :L0
  .line 738
    return-void
  :L1
  .line 730
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    const/4 v1, -2
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 731
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v1, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->val$open:Z
    if-eqz v0, :L6
    const/4 v0, 0
  :L2
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 732
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 734
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/volume/VolumePanel;->root:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$16;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->params()Landroid/view/WindowManager$LayoutParams;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L4
    goto :L0
  :L5
  .line 735
    move-exception v0
    goto :L0
  :L6
  .line 731
    const/16 v0, 8
    goto :L2
.end method
