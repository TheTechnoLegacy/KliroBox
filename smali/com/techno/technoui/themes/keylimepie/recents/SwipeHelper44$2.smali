.class public Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SwipeHelper44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->dismissChild(Landroid/view/View;F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;

.field final synthetic val$animView:Landroid/view/View;

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 283
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;->val$view:Landroid/view/View;
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;->val$animView:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$300(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;)Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;->val$view:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$Callback;->onChildDismissed(Landroid/view/View;)V
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$2;->val$animView:Landroid/view/View;
    const/4 v1, 0
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 287
    return-void
.end method
