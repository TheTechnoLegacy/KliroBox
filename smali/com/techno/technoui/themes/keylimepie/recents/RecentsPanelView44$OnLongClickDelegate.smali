.class public final Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "RecentsPanelView44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "OnLongClickDelegate"
.end annotation

.field mOtherView:Landroid/view/View;

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;Landroid/view/View;)V
  .registers 3
  .prologue
  .line 101
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 102
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;->mOtherView:Landroid/view/View;
  .line 103
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 3
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$OnLongClickDelegate;->mOtherView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->performLongClick()Z
    move-result v0
    return v0
.end method
