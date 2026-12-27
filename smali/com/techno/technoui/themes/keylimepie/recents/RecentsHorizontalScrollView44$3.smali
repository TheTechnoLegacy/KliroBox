.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "RecentsHorizontalScrollView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->update()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 115
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;->val$view:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$3;->val$view:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;->handleOnClick(Landroid/view/View;)V
  .line 118
    return-void
.end method
