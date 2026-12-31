.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "RecentsVerticalScrollView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->update()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)V
  .registers 2
  .prologue
  .line 154
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 4
  .prologue
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->access$100(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->mLastScrollPosition:I
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    const/4 v1, 0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    iget v2, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->mLastScrollPosition:I
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->scrollTo(II)V
  .line 158
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
  .line 159
    invoke-virtual { v0 }, Landroid/view/ViewTreeObserver;->isAlive()Z
    move-result v1
    if-eqz v1, :L0
  .line 160
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  :L0
  .line 162
    return-void
.end method
