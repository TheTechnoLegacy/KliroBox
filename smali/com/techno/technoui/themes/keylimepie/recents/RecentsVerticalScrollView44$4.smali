.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "RecentsVerticalScrollView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->update()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;

.field final synthetic val$thumbnailView:Landroid/view/View;

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;Landroid/view/View;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 127
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->val$view:Landroid/view/View;
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->val$thumbnailView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 6
  .prologue
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->val$view:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "app_description"
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->id(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 130
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->val$view:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$4;->val$thumbnailView:Landroid/view/View;
    invoke-interface { v1, v2, v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;->handleLongPress(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
  .line 131
    const/4 v0, 1
    return v0
.end method
