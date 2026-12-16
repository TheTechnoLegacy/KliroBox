.class Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->dismissItem(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;

.method constructor <init>(Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;)V
  .registers 2
  .prologue
  .line 618
    iput-object p1, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$2;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 621
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$2;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->this$0:Lcom/techno/technoui/rc/RcStyle$ListPanel;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$2;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v1, v1, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->v:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$2;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->this$0:Lcom/techno/technoui/rc/RcStyle$ListPanel;
    iget-object v1, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel;->none:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch$2;->this$1:Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel$ItemTouch;->this$0:Lcom/techno/technoui/rc/RcStyle$ListPanel;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$ListPanel;->list:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 623
    return-void
  :L1
  .line 622
    const/16 v0, 8
    goto :L0
.end method
