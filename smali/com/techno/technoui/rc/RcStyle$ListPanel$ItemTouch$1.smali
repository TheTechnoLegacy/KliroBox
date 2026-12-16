.class Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;

.method constructor <init>(Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;)V
  .registers 2
  .prologue
  .line 594
    iput-object p1, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->longFired:Z
  .line 598
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
  .line 599
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v1, v1, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->it:Lcom/techno/technoui/rc/RcItem;
    new-instance v2, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1$1;-><init>(Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$1;)V
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/rc/RcStyle;->menu(Landroid/view/View;Lcom/techno/technoui/rc/RcItem;Ljava/lang/Runnable;)V
  .line 604
    return-void
.end method
