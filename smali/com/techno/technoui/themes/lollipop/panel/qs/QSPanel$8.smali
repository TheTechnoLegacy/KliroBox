.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
  .registers 2
  .prologue
  .line 558
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 2
  .prologue
  .line 562
    invoke-virtual { p1, p0 }, Landroid/animation/Animator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 563
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 568
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$600(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
    move-result-object v0
    if-eqz v0, :L0
  .line 569
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$8;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)V
  :L0
  .line 571
    return-void
.end method
