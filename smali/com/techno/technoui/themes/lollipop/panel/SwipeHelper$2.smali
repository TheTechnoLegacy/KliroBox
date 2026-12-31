.class public Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SwipeHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->dismissChild(Landroid/view/View;FLjava/lang/Runnable;JZJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;

.field final synthetic val$animView:Landroid/view/View;

.field final synthetic val$endAction:Ljava/lang/Runnable;

.field final synthetic val$view:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/View;Ljava/lang/Runnable;Landroid/view/View;)V
  .registers 5
  .prologue
  .line 352
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$view:Landroid/view/View;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$endAction:Ljava/lang/Runnable;
    iput-object p4, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$animView:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 5
  .prologue
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$400(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$view:Landroid/view/View;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$Callback;->onChildDismissed(Landroid/view/View;)V
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$endAction:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 356
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$endAction:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
  .line 358
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$2;->val$animView:Landroid/view/View;
    const/4 v1, 0
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 359
    return-void
.end method
