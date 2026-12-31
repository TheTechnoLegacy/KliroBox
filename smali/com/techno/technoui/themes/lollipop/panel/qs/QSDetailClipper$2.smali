.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "QSDetailClipper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)V
  .registers 2
  .prologue
  .line 77
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->access$002(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;Landroid/animation/Animator;)Landroid/animation/Animator;
  .line 85
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;->access$200(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailClipper;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 81
    return-void
.end method
