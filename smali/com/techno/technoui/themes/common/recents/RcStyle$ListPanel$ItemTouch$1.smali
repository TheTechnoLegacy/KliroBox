.class public Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;

.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;)V
  .registers 2
  .prologue
  .line 596
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 599
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->longFired:Z
  .line 600
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
  .line 601
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->thumb:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;->this$1:Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;
    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch;->it:Lcom/techno/technoui/themes/common/recents/RcItem;
    new-instance v2, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1$1;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1$1;-><init>(Lcom/techno/technoui/themes/common/recents/RcStyle$ListPanel$ItemTouch$1;)V
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->menu(Landroid/view/View;Lcom/techno/technoui/themes/common/recents/RcItem;Ljava/lang/Runnable;)V
  .line 606
    return-void
.end method
