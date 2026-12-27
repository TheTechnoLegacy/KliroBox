.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;
.source "RecentsPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->handleLongPress(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;

.field final synthetic val$selectedView:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 736
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->val$selectedView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 738
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "recent_remove_item"
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :L2
  .line 739
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$900(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$RecentsScrollView;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->val$selectedView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V
  :L0
  .line 752
    const/4 v0, 1
  :L1
    return v0
  :L2
  .line 740
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "recent_inspect_item"
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :L4
  .line 741
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->val$selectedView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 742
    if-eqz v0, :L3
  .line 743
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->taskDescription:Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 744
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->packageName:Ljava/lang/String;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$1000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Ljava/lang/String;)V
  .line 745
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->show(Z)V
    goto :L0
  :L3
  .line 747
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Oops, no tag on view "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$2;->val$selectedView:Landroid/view/View;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
    move v0, v1
  .line 750
    goto :L1
.end method
