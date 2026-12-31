.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PagedView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->createPostDeleteAnimationRunnable(Landroid/view/View;)Ljava/lang/Runnable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;

.field final synthetic val$dragView:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 2308
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->val$dragView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 13
  .prologue
    const/4 v7, 1
    const/4 v1, 0
  .line 2311
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->val$dragView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->indexOfChild(Landroid/view/View;)I
    move-result v4
  .line 2318
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getVisiblePages([I)V
  .line 2319
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    invoke-virtual { v0, v7, v2 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->boundByReorderablePages(Z[I)V
  .line 2320
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v0, v0, v1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v7
    if-ne v0, v2, :L11
    move v0, v7
  :L0
  .line 2321
    if-nez v0, :L1
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v1
    if-le v4, v2, :L12
  :L1
    move v6, v7
  :L2
  .line 2325
    if-eqz v6, :L3
  .line 2326
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    add-int/lit8 v3, v4, -1
    invoke-virtual { v2, v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->snapToPageImmediately(I)V
  :L3
  .line 2329
    if-eqz v0, :L13
    move v0, v1
  :L4
  .line 2330
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v2, v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v2, v2, v7
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getPageCount()I
    move-result v3
    add-int/lit8 v3, v3, -1
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
  .line 2331
    if-eqz v6, :L14
    move v3, v0
  :L5
  .line 2332
    if-eqz v6, :L6
    add-int/lit8 v0, v4, -1
    move v2, v0
  :L6
  .line 2333
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct { v8 }, Ljava/util/ArrayList;-><init>()V
    move v5, v3
  :L7
  .line 2334
    if-gt v5, v2, :L17
  .line 2335
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildAt(I)Landroid/view/View;
    move-result-object v9
  .line 2341
    if-eqz v6, :L16
  .line 2342
    if-nez v5, :L15
  .line 2344
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v3, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v3
    add-int/2addr v0, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v3, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildWidth(I)I
    move-result v3
    sub-int/2addr v0, v3
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget v3, v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mPageSpacing:I
    sub-int/2addr v0, v3
  :L8
  .line 2349
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v4, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v4
    add-int/2addr v3, v4
    move v4, v0
  :L9
  .line 2357
    invoke-virtual { v9 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/AnimatorSet;
  .line 2358
    if-eqz v0, :L10
  .line 2359
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  :L10
  .line 2364
    invoke-virtual { v9 }, Landroid/view/View;->getAlpha()F
    move-result v0
    const v10, 1008981770
    invoke-static { v0, v10 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-virtual { v9, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 2365
    sub-int v0, v4, v3
    int-to-float v0, v0
    invoke-virtual { v9, v0 }, Landroid/view/View;->setTranslationX(F)V
  .line 2366
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 2367
    const/4 v3, 2
    new-array v3, v3, [Landroid/animation/Animator;
    const-string v4, "translationX"
    new-array v10, v7, [F
    const/4 v11, 0
    aput v11, v10, v1
  .line 2368
    invoke-static { v9, v4, v10 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v1
    const-string v4, "alpha"
    new-array v10, v7, [F
    const/high16 v11, 0x3f800000
    aput v11, v10, v1
  .line 2369
    invoke-static { v9, v4, v10 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object v4
    aput-object v4, v3, v7
  .line 2367
    invoke-virtual { v0, v3 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 2370
    invoke-virtual { v8, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 2371
    invoke-virtual { v9, v0 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 2334
    add-int/lit8 v0, v5, 1
    move v5, v0
    goto/16 :L7
  :L11
    move v0, v1
  .line 2320
    goto/16 :L0
  :L12
    move v6, v1
  .line 2321
    goto/16 :L2
  :L13
  .line 2329
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->mTempVisiblePagesRange:[I
    aget v0, v0, v1
    goto/16 :L4
  :L14
  .line 2331
    add-int/lit8 v3, v4, 1
    goto/16 :L5
  :L15
  .line 2347
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getViewportOffsetX()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    add-int/lit8 v4, v5, -1
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v3
    add-int/2addr v0, v3
    goto :L8
  :L16
  .line 2351
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-virtual { v0, v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    add-int/lit8 v4, v5, -1
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->getChildOffset(I)I
    move-result v3
    sub-int/2addr v0, v3
    move v3, v1
    move v4, v0
  .line 2352
    goto/16 :L9
  :L17
  .line 2374
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 2375
    invoke-virtual { v0, v8 }, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V
  .line 2376
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    invoke-static { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->access$700(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;)I
    move-result v1
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 2377
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9$1;-><init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;)V
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 2391
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
  .line 2393
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->val$dragView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->removeView(Landroid/view/View;)V
  .line 2394
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44$9;->val$dragView:Landroid/view/View;
    invoke-virtual { v0, v1, v7 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/PagedView44;->onRemoveView(Landroid/view/View;Z)V
  .line 2395
    return-void
.end method
