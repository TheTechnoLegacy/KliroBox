.class public Lcom/techno/technoui/settings/about/EggActivity$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "EggActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/about/EggActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/about/EggActivity;

.method constructor <init>(Lcom/techno/technoui/settings/about/EggActivity;)V
  .registers 2
  .prologue
  .line 93
    iput-object p1, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 8
  .prologue
    const/high16 v5, 0x3f800000
    const v4, 1063675494
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/about/EggActivity;->mToast:Landroid/widget/Toast;
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v1, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget v1, v1, Lcom/techno/technoui/settings/about/EggActivity;->hue:F
    const/high16 v2, 0x42200000
    add-float/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v2, v2, Lcom/techno/technoui/settings/about/EggActivity;->rnd:Ljava/util/Random;
    invoke-virtual { v2 }, Ljava/util/Random;->nextFloat()F
    move-result v2
    const/high16 v3, 0x438c0000
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    const/high16 v2, 0x43b40000
    rem-float/2addr v1, v2
    iput v1, v0, Lcom/techno/technoui/settings/about/EggActivity;->hue:F
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget v1, v1, Lcom/techno/technoui/settings/about/EggActivity;->hue:F
    invoke-static { v1 }, Lcom/techno/technoui/settings/about/EggActivity;->hueFilter(F)Landroid/graphics/ColorMatrixColorFilter;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setScaleX(F)V
  .line 101
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { v0, v4 }, Landroid/widget/ImageView;->setScaleY(F)V
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/settings/about/EggActivity$1;->this$0:Lcom/techno/technoui/settings/about/EggActivity;
    iget-object v0, v0, Lcom/techno/technoui/settings/about/EggActivity;->mContent:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v5 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 180
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 103
    return-void
.end method
