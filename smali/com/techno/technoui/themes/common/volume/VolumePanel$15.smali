.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$15;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->animateExtra(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.field final synthetic val$lp:Landroid/view/ViewGroup$LayoutParams;

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;Landroid/view/ViewGroup$LayoutParams;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 710
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iput-object p2, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 713
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 714
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->extra:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$15;->val$lp:Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 715
    return-void
.end method
