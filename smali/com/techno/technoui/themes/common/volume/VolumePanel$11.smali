.class public Lcom/techno/technoui/themes/common/volume/VolumePanel$11;
.super Landroid/animation/AnimatorListenerAdapter;
.source "VolumePanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/volume/VolumePanel;->startSecondary()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;

.method constructor <init>(Lcom/techno/technoui/themes/common/volume/VolumePanel;)V
  .registers 2
  .prologue
  .line 487
    iput-object p1, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
    const/4 v2, 5
  .line 490
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->secIcon:Landroid/widget/ImageView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 491
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iput v2, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->forced:I
  .line 492
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iput v2, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->stream:I
  .line 493
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel;->main:Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;
    iput v2, v0, Lcom/techno/technoui/themes/common/volume/VolumePanel$Row;->stream:I
  .line 494
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->syncSecondary()V
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->update()V
  .line 496
    iget-object v0, p0, Lcom/techno/technoui/themes/common/volume/VolumePanel$11;->this$0:Lcom/techno/technoui/themes/common/volume/VolumePanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/volume/VolumePanel;->bump()V
  .line 497
    return-void
.end method
