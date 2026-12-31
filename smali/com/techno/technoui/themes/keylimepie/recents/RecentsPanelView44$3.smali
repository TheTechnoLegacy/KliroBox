.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;
.super Ljava/lang/Object;
.implements Landroid/widget/PopupMenu$OnDismissListener;
.source "RecentsPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->handleLongPress(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;

.field final synthetic val$thumbnailView:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 755
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;->val$thumbnailView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(Landroid/widget/PopupMenu;)V
  .registers 4
  .prologue
  .line 757
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;->val$thumbnailView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setSelected(Z)V
  .line 758
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->access$1102(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/widget/PopupMenu;)Landroid/widget/PopupMenu;
  .line 759
    return-void
.end method
