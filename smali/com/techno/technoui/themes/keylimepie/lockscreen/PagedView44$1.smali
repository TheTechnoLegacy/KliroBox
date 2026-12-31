.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.field final synthetic val$dragViewIndex:I

.field final synthetic val$pageUnderPointIndex:I

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 1416
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    iput p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$dragViewIndex:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 13
  .prologue
    const/4 v2, -1
    const/4 v3, 1
    const/4 v11, 0
  .line 1421
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    invoke-virtual { v1, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v1
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
  .line 1422
    invoke-virtual { v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getRelativeChildOffset(I)I
    move-result v4
    sub-int/2addr v1, v4
    int-to-float v1, v1
  .line 1421
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$002(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;F)F
  .line 1425
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPage(I)V
  .line 1430
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$dragViewIndex:I
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    if-ge v0, v1, :L5
    move v1, v2
  :L0
  .line 1431
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$dragViewIndex:I
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    if-ge v0, v4, :L6
  .line 1432
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$dragViewIndex:I
    add-int/lit8 v0, v0, 1
  :L1
  .line 1433
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$dragViewIndex:I
    iget v5, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    if-le v4, v5, :L7
  .line 1434
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$dragViewIndex:I
    add-int/lit8 v4, v4, -1
  :L2
    move v5, v0
  :L3
  .line 1435
    if-gt v5, v4, :L8
  .line 1436
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildAt(I)Landroid/view/View;
    move-result-object v6
  .line 1440
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v7, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v7
    add-int/2addr v7, v0
  .line 1441
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    iget-object v8, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    add-int v9, v5, v1
    invoke-virtual { v8, v9 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v8
    add-int/2addr v8, v0
  .line 1445
    invoke-virtual { v6 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/AnimatorSet;
  .line 1446
    if-eqz v0, :L4
  .line 1447
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  :L4
  .line 1450
    sub-int v0, v7, v8
    int-to-float v0, v0
    invoke-virtual { v6, v0 }, Landroid/view/View;->setTranslationX(F)V
  .line 1451
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 1452
    iget-object v7, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget v7, v7, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->REORDERING_REORDER_REPOSITION_DURATION:I
    int-to-long v8, v7
    invoke-virtual { v0, v8, v9 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 1453
    new-array v7, v3, [Landroid/animation/Animator;
    const-string v8, "translationX"
    new-array v9, v3, [F
    const/4 v10, 0
    aput v10, v9, v11
  .line 1454
    invoke-static { v6, v8, v9 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v8
    aput-object v8, v7, v11
  .line 1453
    invoke-virtual { v0, v7 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 1455
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
  .line 1456
    invoke-virtual { v6, v0 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 1435
    add-int/lit8 v0, v5, 1
    move v5, v0
    goto :L3
  :L5
    move v1, v3
  .line 1430
    goto :L0
  :L6
  .line 1432
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    goto :L1
  :L7
  .line 1434
    iget v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    goto :L2
  :L8
  .line 1459
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->removeView(Landroid/view/View;)V
  .line 1460
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    invoke-virtual { v0, v1, v11 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onRemoveView(Landroid/view/View;Z)V
  .line 1461
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    invoke-virtual { v0, v1, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->addView(Landroid/view/View;I)V
  .line 1462
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mDragView:Landroid/view/View;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->val$pageUnderPointIndex:I
    invoke-virtual { v0, v1, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onAddView(Landroid/view/View;I)V
  .line 1463
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$1;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$102(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;I)I
  .line 1464
    return-void
.end method
