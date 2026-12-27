.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;
.source "DismissView.java"

.field private mDismissAllInProgress:Z

.field private mDismissButton:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 31
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 32
    return-void
.end method

.method protected findContentView()Landroid/view/View;
  .registers 2
  .prologue
  .line 36
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->dismiss_text:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public isButtonVisible()Z
  .registers 2
  .prologue
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mDismissButton:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->isButtonStatic()Z
    move-result v0
    return v0
.end method

.method public isOnEmptySpace(FF)Z
  .registers 5
  .prologue
  .line 50
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getX()F
    move-result v0
    cmpg-float v0, p1, v0
    if-ltz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
  .line 51
    invoke-virtual { v0 }, Landroid/view/View;->getX()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    cmpl-float v0, p1, v0
    if-gtz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
  .line 52
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v0
    cmpg-float v0, p2, v0
    if-ltz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
  .line 53
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v0, v1
    cmpl-float v0, p2, v0
    if-lez v0, :L2
  :L0
    const/4 v0, 1
  :L1
  .line 50
    return v0
  :L2
  .line 53
    const/4 v0, 0
    goto :L1
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 41
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->onFinishInflate()V
  .line 42
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->findContentView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mDismissButton:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;
  .line 43
    return-void
.end method

.method public setClipBounds(Landroid/graphics/Rect;)V
  .registers 3
  .prologue
  .line 69
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mDismissAllInProgress:Z
    if-eqz v0, :L1
  :L0
  .line 74
    return-void
  :L1
  .line 73
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StackScrollerDecorView;->setClipBounds(Landroid/graphics/Rect;)V
    goto :L0
.end method

.method public setDismissAllInProgress(Z)V
  .registers 3
  .prologue
  .line 61
    if-eqz p1, :L0
  .line 62
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->setClipBounds(Landroid/graphics/Rect;)V
  :L0
  .line 64
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mDismissAllInProgress:Z
  .line 65
    return-void
.end method

.method public setOnButtonClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
  .prologue
  .line 46
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mContent:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 47
    return-void
.end method

.method public showClearButton()V
  .registers 2
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->mDismissButton:Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissViewButton;->showButton()V
  .line 58
    return-void
.end method
