.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;
.super Landroid/widget/FrameLayout;
.source "QSContainer.java"

.field private mHeightOverride:I

.field private mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 34
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 30
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mHeightOverride:I
  .line 35
    return-void
.end method

.method private updateBottom()V
  .registers 3
  .prologue
  .line 73
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mHeightOverride:I
    const/4 v1, -1
    if-eq v0, v1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mHeightOverride:I
  :L0
  .line 74
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getTop()I
    move-result v1
    add-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->setBottom(I)V
  .line 75
    return-void
  :L1
  .line 73
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getMeasuredHeight()I
    move-result v0
    goto :L0
.end method

.method public getDesiredHeight()I
  .registers 3
  .prologue
  .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->isClosingDetail()Z
    move-result v0
    if-eqz v0, :L1
  .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->getGridHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getPaddingTop()I
    move-result v1
    add-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getPaddingBottom()I
    move-result v1
    add-int/2addr v0, v1
  :L0
  .line 68
    return v0
  :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->getMeasuredHeight()I
    move-result v0
    goto :L0
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 39
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 40
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->quick_settings_panel:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
  .line 41
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .prologue
  .line 45
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 46
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->updateBottom()V
  .line 47
    return-void
.end method

.method public setHeightOverride(I)V
  .registers 2
  .prologue
  .line 56
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->mHeightOverride:I
  .line 57
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSContainer;->updateBottom()V
  .line 58
    return-void
.end method
