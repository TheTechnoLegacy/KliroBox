.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;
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
  .line 550
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 4
  .prologue
  .line 552
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$1200(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)Landroid/view/ViewGroup;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->removeAllViews()V
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;)V
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$7;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->access$1402(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;Z)Z
  .line 555
    return-void
.end method
