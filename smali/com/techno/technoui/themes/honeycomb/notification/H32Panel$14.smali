.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$14;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->collapse(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
  .registers 2
  .prologue
  .line 550
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$14;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .prologue
  .line 553
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$14;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->setBackgroundAlpha(I)V
  .line 554
    return-void
.end method
