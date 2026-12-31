.class public Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SwipeHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;

.field final synthetic val$ev:Landroid/view/MotionEvent;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Landroid/view/MotionEvent;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 242
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->val$ev:Landroid/view/MotionEvent;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 1
  .line 245
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$000(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$100(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Z
    move-result v0
    if-nez v0, :L0
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$102(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;Z)Z
  .line 247
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$000(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Landroid/view/View;
    move-result-object v0
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroid/view/View;->sendAccessibilityEvent(I)V
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$000(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$200(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 250
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->val$ev:Landroid/view/MotionEvent;
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    float-to-int v0, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$200(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)[I
    move-result-object v1
    const/4 v2, 0
    aget v1, v1, v2
    sub-int/2addr v0, v1
  .line 251
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->val$ev:Landroid/view/MotionEvent;
    invoke-virtual { v1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    float-to-int v1, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$200(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)[I
    move-result-object v2
    aget v2, v2, v3
    sub-int/2addr v1, v2
  .line 252
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$300(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;
    move-result-object v2
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;->access$000(Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper;)Landroid/view/View;
    move-result-object v3
    invoke-interface { v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/SwipeHelper$LongPressListener;->onLongPress(Landroid/view/View;II)Z
  :L0
  .line 254
    return-void
.end method
