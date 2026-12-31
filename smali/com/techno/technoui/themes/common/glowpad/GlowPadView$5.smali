.class public Lcom/techno/technoui/themes/common/glowpad/GlowPadView$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "GlowPadView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->startWaveAnimation()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;

.method constructor <init>(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)V
  .registers 2
  .prologue
  .line 687
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$5;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 689
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$5;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->access$900(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    move-result-object v0
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setRadius(F)V
  .line 690
    iget-object v0, p0, Lcom/techno/technoui/themes/common/glowpad/GlowPadView$5;->this$0:Lcom/techno/technoui/themes/common/glowpad/GlowPadView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/glowpad/GlowPadView;->access$900(Lcom/techno/technoui/themes/common/glowpad/GlowPadView;)Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    move-result-object v0
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/PointCloud;->waveManager:Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->setAlpha(F)V
  .line 691
    return-void
.end method
