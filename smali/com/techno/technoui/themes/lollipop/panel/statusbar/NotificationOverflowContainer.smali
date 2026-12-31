.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
.source "NotificationOverflowContainer.java"

.field private mDark:Z

.field private mIconsView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;

.field private mViewInvertHelper:Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 37
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 38
    return-void
.end method

.method public getIconsView()Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
  .registers 2
  .prologue
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mIconsView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
    return-object v0
.end method

.method protected onFinishInflate()V
  .registers 5
  .prologue
  .line 42
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->onFinishInflate()V
  .line 43
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->overflow_icons_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mIconsView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
  .line 44
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mIconsView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->more_text:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->setMoreText(Landroid/widget/TextView;)V
  .line 45
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mIconsView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->more_icon_overflow:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->findViewById(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->setOverflowIndicator(Landroid/view/View;)V
  .line 46
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->content:I
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->findViewById(I)Landroid/view/View;
    move-result-object v1
    const-wide/16 v2, 700
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;-><init>(Landroid/view/View;J)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mViewInvertHelper:Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;
  .line 48
    return-void
.end method

.method public setDark(ZZJ)V
  .registers 6
  .prologue
  .line 52
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;->setDark(ZZJ)V
  .line 53
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mDark:Z
    if-ne v0, p1, :L1
  :L0
  .line 60
    return-void
  :L1
  .line 54
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mDark:Z
  .line 55
    if-eqz p2, :L2
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mViewInvertHelper:Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;
    invoke-virtual { v0, p1, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;->fade(ZJ)V
    goto :L0
  :L2
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowContainer;->mViewInvertHelper:Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ViewInvertHelper;->update(Z)V
    goto :L0
.end method
