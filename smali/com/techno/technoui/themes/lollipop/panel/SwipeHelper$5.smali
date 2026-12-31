.class public Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SwipeHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->snapChild(Landroid/view/View;F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;

.field final synthetic val$animView:Landroid/view/View;

.field final synthetic val$canAnimViewBeDismissed:Z

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Z)V
  .registers 4
  .prologue
  .line 380
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->val$animView:Landroid/view/View;
    iput-boolean p3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->val$canAnimViewBeDismissed:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 382
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->val$animView:Landroid/view/View;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->val$canAnimViewBeDismissed:Z
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$500(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Z)V
  .line 383
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$400(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$5;->val$animView:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->onChildSnappedBack(Landroid/view/View;)V
  .line 384
    return-void
.end method
