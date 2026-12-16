.class Lcom/techno/technoui/kg43/GlowPadView$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "GlowPadView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/kg43/GlowPadView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/kg43/GlowPadView;

.method constructor <init>(Lcom/techno/technoui/kg43/GlowPadView;)V
  .registers 2
  .prologue
  .line 175
    iput-object p1, p0, Lcom/techno/technoui/kg43/GlowPadView$3;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .prologue
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/kg43/GlowPadView$3;->this$0:Lcom/techno/technoui/kg43/GlowPadView;
    invoke-virtual { v0 }, Lcom/techno/technoui/kg43/GlowPadView;->invalidate()V
  .line 178
    return-void
.end method
