.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->show()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
  .registers 2
  .prologue
  .line 130
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$3;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$3;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$3;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L0
  .line 136
    return-void
.end method
