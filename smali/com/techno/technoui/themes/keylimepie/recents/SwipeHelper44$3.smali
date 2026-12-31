.class public Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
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

.field final synthetic val$canAnimViewBeDismissed:Z

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 289
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;->val$animView:Landroid/view/View;
    iput-boolean p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;->val$canAnimViewBeDismissed:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 5
  .prologue
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;->val$animView:Landroid/view/View;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44$3;->val$canAnimViewBeDismissed:Z
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;->access$400(Lcom/techno/technoui/themes/keylimepie/recents/SwipeHelper44;Landroid/view/View;Z)V
  .line 292
    return-void
.end method
