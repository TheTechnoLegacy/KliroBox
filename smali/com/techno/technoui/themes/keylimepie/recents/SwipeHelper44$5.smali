.class public Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SwipeHelper44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->snapChild(Landroid/view/View;F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;

.field final synthetic val$animView:Landroid/view/View;

.field final synthetic val$canAnimViewBeDismissed:Z

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
  .registers 4
  .prologue
  .line 308
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;->val$animView:Landroid/view/View;
    iput-boolean p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;->val$canAnimViewBeDismissed:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 310
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;->val$animView:Landroid/view/View;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$5;->val$canAnimViewBeDismissed:Z
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$400(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
  .line 311
    return-void
.end method
