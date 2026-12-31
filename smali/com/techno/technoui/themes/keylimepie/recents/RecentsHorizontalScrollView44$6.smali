.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RecentsHorizontalScrollView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->onSizeChanged(IIII)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)V
  .registers 2
  .prologue
  .line 307
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 311
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutTransition()Landroid/animation/LayoutTransition;
    move-result-object v0
  .line 312
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/LayoutTransition;->isRunning()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 313
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44$6;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;
    iget v1, v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->mLastScrollPosition:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsHorizontalScrollView44;->scrollTo(II)V
  :L1
  .line 315
    return-void
.end method
