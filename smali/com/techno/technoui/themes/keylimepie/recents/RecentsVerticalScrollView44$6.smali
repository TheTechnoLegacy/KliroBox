.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RecentsVerticalScrollView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->onSizeChanged(IIII)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)V
  .registers 2
  .prologue
  .line 316
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutTransition()Landroid/animation/LayoutTransition;
    move-result-object v0
  .line 321
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/LayoutTransition;->isRunning()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    const/4 v1, 0
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    iget v2, v2, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->mLastScrollPosition:I
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->scrollTo(II)V
  :L1
  .line 324
    return-void
.end method
