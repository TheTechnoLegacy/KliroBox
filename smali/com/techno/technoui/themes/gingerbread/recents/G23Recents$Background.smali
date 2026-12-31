.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;
.super Landroid/widget/LinearLayout;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Background"
.end annotation

.field bgd:Landroid/graphics/drawable/Drawable;

.field sizeChanged:Z

.field final t0:Landroid/graphics/Rect;

.field final t1:Landroid/graphics/Rect;

.method constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 7
  .prologue
    const/4 v4, 0
  .line 487
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 484
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t0:Landroid/graphics/Rect;
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t1:Landroid/graphics/Rect;
  :L0
  .line 489
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "g23_recent_dialog_background"
    const-string v2, "drawable"
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 490
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
  :L1
  .line 494
    invoke-virtual { p0, v4, v4, v4, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->setPadding(IIII)V
  .line 495
    const/16 v0, 17
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->setGravity(I)V
  .line 496
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->setWillNotDraw(Z)V
  .line 497
    return-void
  :L2
  .line 491
    move-exception v0
  .line 492
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
    goto :L1
.end method

.method childBounds(Landroid/graphics/Rect;)V
  .registers 6
  .prologue
  .line 522
    const v0, 2147483647
    iput v0, p1, Landroid/graphics/Rect;->top:I
    iput v0, p1, Landroid/graphics/Rect;->left:I
  .line 523
    const/high16 v0, 0x80000000
    iput v0, p1, Landroid/graphics/Rect;->right:I
    iput v0, p1, Landroid/graphics/Rect;->bottom:I
  .line 524
    const/4 v0, 0
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L2
  .line 525
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 526
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v2
    if-nez v2, :L1
  .line 527
    iget v2, p1, Landroid/graphics/Rect;->left:I
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, p1, Landroid/graphics/Rect;->left:I
  .line 528
    iget v2, p1, Landroid/graphics/Rect;->top:I
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, p1, Landroid/graphics/Rect;->top:I
  .line 529
    iget v2, p1, Landroid/graphics/Rect;->right:I
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, p1, Landroid/graphics/Rect;->right:I
  .line 530
    iget v2, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v1
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, p1, Landroid/graphics/Rect;->bottom:I
  :L1
  .line 524
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 533
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 5
  .prologue
    const/4 v0, 1
  .line 537
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v1
    const/4 v2, 4
    if-ne v1, v2, :L1
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v1
    if-ne v1, v0, :L1
  .line 538
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->hide()V
  :L0
  .line 541
    return v0
  :L1
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    goto :L0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 506
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 507
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->sizeChanged:Z
    if-eqz v0, :L0
  .line 508
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->sizeChanged:Z
  .line 509
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t1:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  .line 510
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t0:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->childBounds(Landroid/graphics/Rect;)V
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t0:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t1:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, v1
  .line 512
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t0:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->t1:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v1, v2
  .line 513
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->getRight()I
    move-result v3
    invoke-virtual { v2, v4, v0, v3, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 515
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L1
  .line 517
    const/16 v0, 191
    invoke-virtual { p1, v0, v4, v4, v4 }, Landroid/graphics/Canvas;->drawARGB(IIII)V
  .line 518
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V
  .line 519
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 7
  .prologue
  .line 546
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->sizeChanged:Z
  .line 547
    invoke-super/range { p0 .. p5 }, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
  .line 548
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
  .registers 3
  .prologue
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$Background;->bgd:Landroid/graphics/drawable/Drawable;
    if-eq p1, v0, :L0
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
