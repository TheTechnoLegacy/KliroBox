.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;
.super Landroid/widget/LinearLayout;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "IconMerger"
.end annotation

.field moreNumber:I

.field final moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
  .registers 8
  .prologue
    const/4 v4, 0
  .line 477
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
  .line 478
    invoke-direct { p0, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 479
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->setOrientation(I)V
  .line 480
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    invoke-direct { v0, p1, p2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;-><init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
  .line 481
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    const-string v1, "stat_notify_more"
    invoke-virtual { p1, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 482
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    iget v2, p1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    iget v3, p1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-super { p0, v0, v4, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 483
    return-void
.end method

.method addIcon(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;I)V
  .registers 6
  .prologue
  .line 486
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget v1, v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget v2, v2, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->iconSize:I
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-super { p0, p1, p2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 487
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 17
  .prologue
  .line 491
    invoke-super/range { p0 .. p5 }, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
  .line 492
    sub-int v4, p4, p2
  .line 493
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getChildCount()I
    move-result v6
  .line 495
    const/4 v0, -1
  .line 496
    add-int/lit8 v1, v6, -1
  :L0
    if-ltz v1, :L1
  .line 497
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 498
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v5, 8
    if-eq v3, v5, :L4
  .line 499
    invoke-virtual { v2 }, Landroid/view/View;->getRight()I
    move-result v0
  :L1
  .line 503
    const/4 v3, -1
  .line 504
    const/4 v1, -1
  .line 505
    const/4 v2, 0
  :L2
    if-ge v2, v6, :L6
  .line 506
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 507
    iget-object v7, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    if-ne v5, v7, :L5
  .line 508
    add-int/lit8 v1, v2, 1
  :L3
  .line 505
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
  .line 496
    add-int/lit8 v1, v1, -1
    goto :L0
  :L5
  .line 509
    invoke-virtual { v5 }, Landroid/view/View;->getVisibility()I
    move-result v7
    const/16 v8, 8
    if-eq v7, v8, :L3
  .line 510
    invoke-virtual { v5 }, Landroid/view/View;->getLeft()I
    move-result v3
  :L6
  .line 514
    if-gez v1, :L8
  :L7
  .line 557
    return-void
  :L8
  .line 517
    const/4 v2, 0
  .line 518
    sub-int v5, v0, v3
    if-gt v5, v4, :L9
  .line 519
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getLeft()I
    move-result v2
    sub-int v2, v3, v2
  .line 520
    sub-int/2addr v3, v2
  .line 521
    sub-int/2addr v0, v2
  .line 522
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    const/4 v5, 0
    iget-object v7, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    invoke-virtual { v7 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getTop()I
    move-result v7
    const/4 v8, 0
    iget-object v9, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    invoke-virtual { v9 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getBottom()I
    move-result v9
    invoke-virtual { v4, v5, v7, v8, v9 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->layout(IIII)V
  :L9
  .line 524
    sub-int/2addr v0, p4
  .line 525
    const/4 v4, -1
  .line 526
    add-int/2addr v0, v3
    add-int v7, v0, v2
  .line 527
    const/4 v2, 0
    move v5, v1
  :L10
  .line 528
    if-ge v5, v6, :L17
  .line 529
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
  .line 530
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getVisibility()I
    move-result v1
    const/16 v8, 8
    if-eq v1, v8, :L13
  .line 531
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getLeft()I
    move-result v8
  .line 532
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getRight()I
    move-result v9
  .line 533
    if-ge v8, v7, :L15
  .line 534
    const/4 v1, 0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getTop()I
    move-result v8
    const/4 v9, 0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getBottom()I
    move-result v10
    invoke-virtual { v0, v1, v8, v9, v10 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->layout(IIII)V
  .line 535
    iget v1, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->number:I
  .line 536
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getTag()Ljava/lang/Object;
    move-result-object v0
  .line 537
    instance-of v8, v0, Ljava/lang/Integer;
    if-eqz v8, :L20
  .line 538
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L11
  .line 540
    if-nez v0, :L14
  .line 541
    add-int/lit8 v0, v2, 1
  :L12
    move v2, v0
  :L13
  .line 528
    add-int/lit8 v1, v5, 1
    move v5, v1
    goto :L10
  :L14
  .line 542
    if-lez v0, :L19
  .line 543
    add-int/2addr v0, v2
    goto :L12
  :L15
  .line 546
    if-gez v4, :L18
  .line 547
    sub-int v1, v8, v3
  :L16
  .line 549
    sub-int v4, v8, v1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getTop()I
    move-result v8
    sub-int/2addr v9, v1
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->getBottom()I
    move-result v10
    invoke-virtual { v0, v4, v8, v9, v10 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->layout(IIII)V
    move v4, v1
    goto :L13
  :L17
  .line 553
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreNumber:I
    if-eq v0, v2, :L7
  .line 554
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreNumber:I
  .line 555
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconMerger;->moreView:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$IconView;->setNumber(I)V
    goto/16 :L7
  :L18
    move v1, v4
    goto :L16
  :L19
    move v0, v2
    goto :L12
  :L20
    move v0, v1
    goto :L11
.end method
