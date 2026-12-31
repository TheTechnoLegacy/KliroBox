.class public Lcom/techno/technoui/themes/common/glowpad/Tweener$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Tweener.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/Tweener;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 140
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 149
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->access$000(Landroid/animation/Animator;)V
  .line 150
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 144
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->access$000(Landroid/animation/Animator;)V
  .line 145
    return-void
.end method
