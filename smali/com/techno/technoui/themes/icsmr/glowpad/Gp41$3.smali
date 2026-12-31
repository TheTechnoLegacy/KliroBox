.class public Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "Gp41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .registers 2
  .prologue
  .line 171
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$3;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .prologue
  .line 173
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$3;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;->invalidate()V
  .line 174
    return-void
.end method
