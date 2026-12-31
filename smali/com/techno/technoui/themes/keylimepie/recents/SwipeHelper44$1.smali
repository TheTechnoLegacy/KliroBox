.class public Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SwipeHelper44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)V
  .registers 2
  .prologue
  .line 208
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$100(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Z
    move-result v0
    if-nez v0, :L0
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$102(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Z)Z
  .line 213
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroid/view/View;->sendAccessibilityEvent(I)V
  .line 214
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$200(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Landroid/view/View$OnLongClickListener;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Landroid/view/View;
    move-result-object v1
    invoke-interface { v0, v1 }, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z
  :L0
  .line 216
    return-void
.end method
